import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('mobile targets declare camera usage for QR scanning', () {
    final androidManifest = File(
      'android/app/src/main/AndroidManifest.xml',
    ).readAsStringSync();
    final iosInfo = File('ios/Runner/Info.plist').readAsStringSync();

    expect(androidManifest, contains('android.permission.CAMERA'));
    expect(iosInfo, contains('<key>NSCameraUsageDescription</key>'));
    expect(iosInfo, contains('scan Cyclock backup QR codes'));
  });

  test('web target includes its Drift worker and matching SQLite wasm', () {
    final workerSource = File('web/drift_worker.dart');
    final workerScript = File('web/drift_worker.dart.js');
    final sqliteWasm = File('web/sqlite3.wasm');

    expect(workerSource.readAsStringSync(), contains('workerMainForOpen'));
    expect(workerScript.lengthSync(), greaterThan(100000));
    expect(sqliteWasm.lengthSync(), greaterThan(500000));
  });
}
