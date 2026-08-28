import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  const assignments = {
    'android': 'assets/icon/platforms/android.png',
    'ios': 'assets/icon/platforms/ios.png',
    'web': 'assets/icon/platforms/web.png',
    'windows': 'assets/icon/platforms/windows.png',
    'macos': 'assets/icon/platforms/macos.png',
    'linux': 'assets/icon/platforms/linux.png',
  };

  test('each Flutter platform has its own non-empty icon source', () {
    for (final assignment in assignments.entries) {
      final icon = File(assignment.value);

      expect(
        icon.existsSync(),
        isTrue,
        reason: '${assignment.key} icon missing',
      );
      expect(
        icon.lengthSync(),
        greaterThan(0),
        reason: '${assignment.key} icon is empty',
      );
    }

    expect(assignments.values.toSet(), hasLength(assignments.length));
  });

  test('launcher configuration assigns each generated platform source', () {
    final config = File('flutter_launcher_icons.yaml').readAsStringSync();

    for (final platform in ['android', 'ios', 'web', 'windows', 'macos']) {
      expect(config, contains(assignments[platform]));
    }
  });

  test('Linux runner installs and loads its dedicated icon', () {
    final cmake = File('linux/CMakeLists.txt').readAsStringSync();
    final runner = File('linux/runner/my_application.cc').readAsStringSync();

    expect(cmake, contains(assignments['linux']));
    expect(cmake, contains('RENAME "cyclocks.png"'));
    expect(runner, contains('gtk_window_set_icon_from_file'));
    expect(runner, contains('"data", "cyclocks.png"'));
  });
}
