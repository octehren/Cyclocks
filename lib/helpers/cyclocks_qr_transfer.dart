import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';

class CyclocksQrFormatException implements Exception {
  const CyclocksQrFormatException(this.message);

  final String message;

  @override
  String toString() => message;
}

class CyclocksQrTransfer {
  factory CyclocksQrTransfer.fromBytes(
    Uint8List bytes, {
    int chunkSize = defaultChunkSize,
  }) {
    if (chunkSize <= 0) {
      throw ArgumentError.value(chunkSize, 'chunkSize', 'Must be positive.');
    }
    final checksum = _checksumBytes(bytes);
    return CyclocksQrTransfer._(
      originalByteCount: bytes.length,
      checksum: checksum,
      frames: _encodeFrames(bytes, chunkSize, checksum),
    );
  }

  const CyclocksQrTransfer._({
    required this.originalByteCount,
    required this.checksum,
    required this.frames,
  });

  static const String prefix = 'CYCLOCKSQR';
  static const int formatVersion = 1;
  static const int defaultChunkSize = 700;

  final int originalByteCount;
  final String checksum;
  final List<String> frames;

  static List<String> _encodeFrames(
    Uint8List bytes,
    int chunkSize,
    String checksum,
  ) {
    final compressed = const GZipEncoder().encodeBytes(bytes, level: 9);
    final encoded = base64UrlEncode(compressed);
    final chunks = <String>[];

    for (var offset = 0; offset < encoded.length; offset += chunkSize) {
      final end = (offset + chunkSize).clamp(0, encoded.length);
      chunks.add(encoded.substring(offset, end));
    }
    if (chunks.isEmpty) chunks.add('');

    final transferId = '$checksum-${bytes.length.toRadixString(16)}';
    return List<String>.unmodifiable([
      for (var index = 0; index < chunks.length; index++)
        '$prefix:$formatVersion:$transferId:${index + 1}:${chunks.length}:'
            '${bytes.length}:$checksum:${chunks[index]}',
    ]);
  }
}

enum CyclocksQrFrameStatus { ignored, progress, complete }

class CyclocksQrFrameUpdate {
  const CyclocksQrFrameUpdate._({
    required this.status,
    required this.received,
    required this.total,
    this.bytes,
    this.startedNewTransfer = false,
  });

  const CyclocksQrFrameUpdate.ignored()
    : this._(status: CyclocksQrFrameStatus.ignored, received: 0, total: 0);

  final CyclocksQrFrameStatus status;
  final int received;
  final int total;
  final Uint8List? bytes;
  final bool startedNewTransfer;

  bool get isComplete => status == CyclocksQrFrameStatus.complete;
}

class CyclocksQrAssembler {
  static const int _maximumFrames = 4096;
  static const int _maximumBackupBytes = 64 * 1024 * 1024;

  String? _transferId;
  int? _total;
  int? _originalByteCount;
  String? _checksum;
  final Map<int, String> _chunks = {};

  int get received => _chunks.length;
  int get total => _total ?? 0;

  void reset() {
    _transferId = null;
    _total = null;
    _originalByteCount = null;
    _checksum = null;
    _chunks.clear();
  }

  CyclocksQrFrameUpdate addFrame(String rawValue) {
    if (!rawValue.startsWith('${CyclocksQrTransfer.prefix}:')) {
      return const CyclocksQrFrameUpdate.ignored();
    }

    final parts = rawValue.split(':');
    if (parts.length != 8) {
      throw const CyclocksQrFormatException(
        'This is not a valid Cyclocks QR transfer frame.',
      );
    }

    final version = int.tryParse(parts[1]);
    final transferId = parts[2];
    final index = int.tryParse(parts[3]);
    final total = int.tryParse(parts[4]);
    final originalByteCount = int.tryParse(parts[5]);
    final checksum = parts[6];
    final chunk = parts[7];

    if (version != CyclocksQrTransfer.formatVersion ||
        transferId.isEmpty ||
        index == null ||
        total == null ||
        index < 1 ||
        total < 1 ||
        index > total ||
        total > _maximumFrames ||
        originalByteCount == null ||
        originalByteCount < 0 ||
        originalByteCount > _maximumBackupBytes ||
        !RegExp(r'^[0-9a-f]{8}$').hasMatch(checksum)) {
      throw const CyclocksQrFormatException(
        'This Cyclocks QR transfer frame is invalid or unsupported.',
      );
    }

    var startedNewTransfer = false;
    if (_transferId != transferId) {
      reset();
      _transferId = transferId;
      _total = total;
      _originalByteCount = originalByteCount;
      _checksum = checksum;
      startedNewTransfer = true;
    }

    if (_total != total ||
        _originalByteCount != originalByteCount ||
        _checksum != checksum) {
      throw const CyclocksQrFormatException(
        'The scanned QR frames do not belong to one consistent transfer.',
      );
    }

    final zeroBasedIndex = index - 1;
    final existing = _chunks[zeroBasedIndex];
    if (existing != null && existing != chunk) {
      throw const CyclocksQrFormatException(
        'A scanned QR frame conflicts with an earlier frame.',
      );
    }
    _chunks[zeroBasedIndex] = chunk;

    if (_chunks.length != total) {
      return CyclocksQrFrameUpdate._(
        status: CyclocksQrFrameStatus.progress,
        received: _chunks.length,
        total: total,
        startedNewTransfer: startedNewTransfer,
      );
    }

    final encoded = List<String>.generate(
      total,
      (frameIndex) => _chunks[frameIndex]!,
      growable: false,
    ).join();
    late final Uint8List bytes;
    try {
      final compressed = base64Url.decode(encoded);
      bytes = const GZipDecoder().decodeBytes(compressed, verify: true);
    } on Object {
      reset();
      throw const CyclocksQrFormatException(
        'The scanned Cyclocks QR transfer is incomplete or damaged.',
      );
    }

    if (bytes.length != originalByteCount ||
        _checksumBytes(bytes) != checksum) {
      reset();
      throw const CyclocksQrFormatException(
        'The scanned Cyclocks QR transfer failed its integrity check.',
      );
    }

    reset();
    return CyclocksQrFrameUpdate._(
      status: CyclocksQrFrameStatus.complete,
      received: total,
      total: total,
      bytes: bytes,
      startedNewTransfer: startedNewTransfer,
    );
  }
}

String _checksumBytes(List<int> bytes) {
  var hash = 0x811c9dc5;
  for (final byte in bytes) {
    hash = ((hash ^ byte) * 0x01000193) & 0xffffffff;
  }
  return hash.toRadixString(16).padLeft(8, '0');
}
