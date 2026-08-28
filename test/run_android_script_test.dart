import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory sandbox;
  late File calls;
  late File script;

  setUp(() async {
    sandbox = await Directory.systemTemp.createTemp('cyclocks-run-android-');
    calls = File('${sandbox.path}/calls.log');
    script = File('${Directory.current.path}/tool/run-android.sh');

    final sdk = Directory('${sandbox.path}/sdk');
    final bin = Directory('${sandbox.path}/bin');
    await Directory('${sdk.path}/platform-tools').create(recursive: true);
    await Directory('${sdk.path}/emulator').create(recursive: true);
    await bin.create(recursive: true);

    await _writeExecutable(
      File('${sdk.path}/platform-tools/adb'),
      r'''#!/usr/bin/env bash
printf 'adb %s\n' "$*" >> "$FAKE_CALLS"
if [[ "${1:-}" == "devices" ]]; then
  printf 'List of devices attached\n'
  if [[ "${FAKE_ATTACHED:-0}" == "1" ]]; then
    printf 'emulator-5554\tdevice\n'
  fi
elif [[ "${1:-}" == "wait-for-device" && "${FAKE_ATTACHED:-0}" == "0" ]]; then
  until grep -q '^emulator ' "$FAKE_CALLS"; do
    sleep 0.01
  done
elif [[ "$*" == "shell getprop sys.boot_completed" ]]; then
  printf '1\n'
fi
''',
    );
    await _writeExecutable(
      File('${sdk.path}/emulator/emulator'),
      r'''#!/usr/bin/env bash
printf 'emulator %s\n' "$*" >> "$FAKE_CALLS"
''',
    );
    await _writeExecutable(File('${bin.path}/flutter'), r'''#!/usr/bin/env bash
printf 'flutter %s\n' "$*" >> "$FAKE_CALLS"
''');
  });

  tearDown(() async {
    await sandbox.delete(recursive: true);
  });

  Future<ProcessResult> runScript({
    required Map<String, String> environment,
    List<String> arguments = const [],
  }) {
    final sdkPath = '${sandbox.path}/sdk';
    final binPath = '${sandbox.path}/bin';
    return Process.run(
      script.path,
      arguments,
      workingDirectory: Directory.current.path,
      environment: {
        'ANDROID_HOME': sdkPath,
        'FAKE_CALLS': calls.path,
        'PATH': '$binPath:${Platform.environment['PATH']}',
        ...environment,
      },
    );
  }

  test('reuses an attached emulator and forwards Flutter arguments', () async {
    final result = await runScript(
      environment: {'FAKE_ATTACHED': '1'},
      arguments: ['--release', '--dart-define=DEMO=true'],
    );

    expect(result.exitCode, 0, reason: result.stderr as String);
    expect(
      await calls.readAsLines(),
      containsAllInOrder([
        'adb devices',
        'adb wait-for-device',
        'adb shell getprop sys.boot_completed',
        'flutter run -d emulator --release --dart-define=DEMO=true',
      ]),
    );
  });

  test(
    'starts a new Linux emulator with the configured audio backend',
    () async {
      final result = await runScript(
        environment: {
          'FAKE_ATTACHED': '0',
          'CYLOCKS_ANDROID_AUDIO_BACKEND': 'pa',
        },
      );

      expect(result.exitCode, 0, reason: result.stderr as String);
      expect(
        await calls.readAsLines(),
        contains('emulator -avd myEmu -no-snapshot-save -audio pa'),
      );
      expect(result.stdout, contains('Emulator audio backend: pa'));
    },
  );

  test('allows automatic backend selection to be restored', () async {
    final result = await runScript(
      environment: {'FAKE_ATTACHED': '0', 'CYLOCKS_ANDROID_AUDIO_BACKEND': ''},
    );

    expect(result.exitCode, 0, reason: result.stderr as String);
    expect(
      await calls.readAsLines(),
      contains('emulator -avd myEmu -no-snapshot-save'),
    );
    expect(await calls.readAsString(), isNot(contains(' -audio ')));
  });
}

Future<void> _writeExecutable(File file, String contents) async {
  await file.writeAsString(contents);
  final chmod = await Process.run('chmod', ['+x', file.path]);
  if (chmod.exitCode != 0) {
    throw StateError('Could not make ${file.path} executable: ${chmod.stderr}');
  }
}
