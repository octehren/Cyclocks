import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';

abstract interface class CyclocksBackupFileGateway {
  Future<bool> saveBackup({required String filename, required Uint8List bytes});

  Future<Uint8List?> pickBackup();
}

class FilePickerCyclocksBackupFileGateway implements CyclocksBackupFileGateway {
  @override
  Future<bool> saveBackup({
    required String filename,
    required Uint8List bytes,
  }) async {
    final savedPath = await FilePicker.saveFile(
      dialogTitle: 'Export Cyclock data',
      fileName: filename,
      type: FileType.custom,
      allowedExtensions: const ['cyclocks'],
      bytes: bytes,
    );
    return kIsWeb || savedPath != null;
  }

  @override
  Future<Uint8List?> pickBackup() async {
    final result = await FilePicker.pickFiles(
      dialogTitle: 'Import Cyclock data',
      type: FileType.custom,
      allowedExtensions: const ['cyclocks'],
      allowMultiple: false,
      withData: true,
    );
    if (result == null || result.files.isEmpty) return null;

    final bytes = result.files.single.bytes;
    if (bytes == null) {
      throw StateError('The selected backup file could not be read.');
    }
    return bytes;
  }
}
