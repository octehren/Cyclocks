import 'dart:math';

import 'package:cyclocks/helpers/cyclocks_qr_platform.dart';
import 'package:cyclocks/helpers/cyclocks_qr_transfer.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Cyclocks QR transfer', () {
    test('reassembles multi-frame data in any order', () {
      final bytes = _randomBytes(8000);
      final transfer = CyclocksQrTransfer.fromBytes(bytes, chunkSize: 120);
      final assembler = CyclocksQrAssembler();

      expect(transfer.frames.length, greaterThan(1));
      CyclocksQrFrameUpdate? completed;
      for (final frame in transfer.frames.reversed) {
        final update = assembler.addFrame(frame);
        if (update.isComplete) completed = update;
      }

      expect(completed, isNotNull);
      final result = completed!;
      expect(result.received, transfer.frames.length);
      expect(result.total, transfer.frames.length);
      expect(result.bytes, orderedEquals(bytes));
    });

    test('ignores unrelated codes and duplicate frames', () {
      final transfer = CyclocksQrTransfer.fromBytes(
        _randomBytes(2000),
        chunkSize: 100,
      );
      final assembler = CyclocksQrAssembler();

      expect(
        assembler.addFrame('https://cyclocks.example').status,
        CyclocksQrFrameStatus.ignored,
      );
      final first = assembler.addFrame(transfer.frames.first);
      final duplicate = assembler.addFrame(transfer.frames.first);

      expect(first.received, 1);
      expect(duplicate.received, 1);
      expect(assembler.received, 1);
    });

    test('rejects damaged transfers instead of returning partial data', () {
      final transfer = CyclocksQrTransfer.fromBytes(
        _randomBytes(3000),
        chunkSize: 100,
      );
      final frames = transfer.frames.toList();
      final firstFrame = frames.first;
      frames[0] =
          firstFrame.substring(0, firstFrame.length - 1) +
          (firstFrame.endsWith('A') ? 'B' : 'A');
      final assembler = CyclocksQrAssembler();

      for (final frame in frames.take(frames.length - 1)) {
        assembler.addFrame(frame);
      }
      expect(
        () => assembler.addFrame(frames.last),
        throwsA(isA<CyclocksQrFormatException>()),
      );
      expect(assembler.received, 0);
    });

    test('starts over automatically when a different transfer appears', () {
      final first = CyclocksQrTransfer.fromBytes(
        _randomBytes(2000, seed: 1),
        chunkSize: 100,
      );
      final second = CyclocksQrTransfer.fromBytes(
        _randomBytes(2000, seed: 2),
        chunkSize: 100,
      );
      final assembler = CyclocksQrAssembler();

      assembler.addFrame(first.frames.first);
      final update = assembler.addFrame(second.frames.first);

      expect(update.startedNewTransfer, isTrue);
      expect(update.received, 1);
    });
  });

  group('Cyclocks QR platform roles', () {
    test('web and desktop platforms display QR data', () {
      expect(
        cyclocksQrRoleFor(platform: TargetPlatform.android, isWeb: true),
        CyclocksQrRole.display,
      );
      for (final platform in const [
        TargetPlatform.linux,
        TargetPlatform.macOS,
        TargetPlatform.windows,
      ]) {
        expect(
          cyclocksQrRoleFor(platform: platform, isWeb: false),
          CyclocksQrRole.display,
        );
      }
    });

    test('Android and iOS scan while unsupported platforms show no action', () {
      expect(
        cyclocksQrRoleFor(platform: TargetPlatform.android, isWeb: false),
        CyclocksQrRole.scan,
      );
      expect(
        cyclocksQrRoleFor(platform: TargetPlatform.iOS, isWeb: false),
        CyclocksQrRole.scan,
      );
      expect(
        cyclocksQrRoleFor(platform: TargetPlatform.fuchsia, isWeb: false),
        CyclocksQrRole.unavailable,
      );
    });
  });
}

Uint8List _randomBytes(int length, {int seed = 42}) {
  final random = Random(seed);
  return Uint8List.fromList(
    List<int>.generate(length, (_) => random.nextInt(256)),
  );
}
