import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory sandbox;
  late Directory fakeRoot;
  late File calls;
  late File script;

  setUp(() async {
    sandbox = await Directory.systemTemp.createTemp('cyclocks-linux-install-');
    fakeRoot = Directory('${sandbox.path}/root');
    calls = File('${sandbox.path}/calls.log');
    script = File('${sandbox.path}/install_linux.sh');
    final fakeBin = Directory('${sandbox.path}/bin');

    await fakeRoot.create(recursive: true);
    await fakeBin.create(recursive: true);
    await script.writeAsString(
      await File('${Directory.current.path}/install_linux.sh').readAsString(),
    );
    await _makeExecutable(script);

    await _writeExecutable(
      File('${fakeBin.path}/flutter'),
      r'''#!/usr/bin/env bash
printf 'flutter %s\n' "$*" >> "$FAKE_CALLS"
mkdir -p build/linux/x64/release/bundle
printf '#!/usr/bin/env bash\n' > build/linux/x64/release/bundle/cyclocks
chmod +x build/linux/x64/release/bundle/cyclocks
''',
    );
    await _writeExecutable(File('${fakeBin.path}/sudo'), r'''#!/usr/bin/env bash
printf 'sudo %s\n' "$*" >> "$FAKE_CALLS"
command_name="$1"
shift
case "$command_name" in
  rm)
    target="${@: -1}"
    case "$target" in
      /opt/cyclocks) target="$FAKE_ROOT/opt/cyclocks" ;;
      /usr/bin/cyclocks) target="$FAKE_ROOT/usr/bin/cyclocks" ;;
      *) exit 90 ;;
    esac
    /usr/bin/rm "${@:1:$#-1}" "$target"
    ;;
  mv)
    source_path="${@: -2:1}"
    target="${@: -1}"
    [[ "$target" == "/opt/cyclocks" ]] || exit 91
    mkdir -p "$FAKE_ROOT/opt"
    /usr/bin/mv "$source_path" "$FAKE_ROOT/opt/cyclocks"
    ;;
  ln)
    link_target="${@: -2:1}"
    link_path="${@: -1}"
    [[ "$link_target" == "/opt/cyclocks/cyclocks" ]] || exit 92
    [[ "$link_path" == "/usr/bin/cyclocks" ]] || exit 93
    mkdir -p "$FAKE_ROOT/usr/bin"
    /usr/bin/ln -s "$link_target" "$FAKE_ROOT/usr/bin/cyclocks"
    ;;
  *) exit 94 ;;
esac
''');
  });

  tearDown(() async {
    await sandbox.delete(recursive: true);
  });

  test('installs only the release bundle and resets the binary link', () async {
    final oldInstall = Directory('${fakeRoot.path}/opt/cyclocks');
    final oldLink = File('${fakeRoot.path}/usr/bin/cyclocks');
    await oldInstall.create(recursive: true);
    await File('${oldInstall.path}/old').writeAsString('old install');
    await oldLink.parent.create(recursive: true);
    await oldLink.writeAsString('old link target');

    final result = await Process.run(
      script.path,
      const [],
      workingDirectory: sandbox.path,
      environment: {
        'FAKE_CALLS': calls.path,
        'FAKE_ROOT': fakeRoot.path,
        'PATH': '${sandbox.path}/bin:${Platform.environment['PATH']}',
      },
    );

    expect(result.exitCode, 0, reason: result.stderr as String);
    expect(await calls.readAsLines(), [
      'flutter build linux --release',
      'sudo rm -rf -- /opt/cyclocks',
      'sudo mv -- ${sandbox.path}/build/linux/x64/release/bundle /opt/cyclocks',
      'sudo rm -f -- /usr/bin/cyclocks',
      'sudo ln -s -- /opt/cyclocks/cyclocks /usr/bin/cyclocks',
    ]);
    expect(File('${oldInstall.path}/old').existsSync(), isFalse);
    expect(File('${oldInstall.path}/cyclocks').existsSync(), isTrue);
    expect(
      Link('${fakeRoot.path}/usr/bin/cyclocks').targetSync(),
      '/opt/cyclocks/cyclocks',
    );
    expect(
      Directory('${sandbox.path}/build/linux/x64/release/bundle').existsSync(),
      isFalse,
    );
  });

  test('rejects build-mode arguments before changing anything', () async {
    final result = await Process.run(
      script.path,
      ['--debug'],
      workingDirectory: sandbox.path,
      environment: {
        'FAKE_CALLS': calls.path,
        'FAKE_ROOT': fakeRoot.path,
        'PATH': '${sandbox.path}/bin:${Platform.environment['PATH']}',
      },
    );

    expect(result.exitCode, 2);
    expect(result.stderr, contains('always builds and installs the release'));
    expect(calls.existsSync(), isFalse);
  });
}

Future<void> _writeExecutable(File file, String contents) async {
  await file.writeAsString(contents);
  await _makeExecutable(file);
}

Future<void> _makeExecutable(File file) async {
  final chmod = await Process.run('chmod', ['+x', file.path]);
  if (chmod.exitCode != 0) {
    throw StateError('Could not make ${file.path} executable: ${chmod.stderr}');
  }
}
