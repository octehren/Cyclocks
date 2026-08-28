import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Android uses the Cyclocks application name', () {
    final manifest = File(
      'android/app/src/main/AndroidManifest.xml',
    ).readAsStringSync();
    final gradle = File('android/app/build.gradle.kts').readAsStringSync();
    final activity = File(
      'android/app/src/main/kotlin/services/sassysoftware/cyclocks/'
      'MainActivity.kt',
    ).readAsStringSync();

    expect(manifest, contains('android:label="cyclocks"'));
    expect(
      gradle,
      contains('applicationId = "services.sassysoftware.cyclocks"'),
    );
    expect(activity, contains('package services.sassysoftware.cyclocks'));
  });

  test('Linux builds the cyclocks executable and application identity', () {
    final cmake = File('linux/CMakeLists.txt').readAsStringSync();
    final runner = File('linux/runner/my_application.cc').readAsStringSync();

    expect(cmake, contains('set(BINARY_NAME "cyclocks")'));
    expect(
      cmake,
      contains('set(APPLICATION_ID "services.sassysoftware.cyclocks")'),
    );
    expect(
      runner,
      contains('gtk_header_bar_set_title(header_bar, "Cyclocks")'),
    );
    expect(runner, contains('gtk_window_set_title(window, "Cyclocks")'));
  });

  test('Windows builds the cyclocks executable and product identity', () {
    final cmake = File('windows/CMakeLists.txt').readAsStringSync();
    final runner = File('windows/runner/main.cpp').readAsStringSync();
    final resources = File('windows/runner/Runner.rc').readAsStringSync();

    expect(cmake, contains('set(BINARY_NAME "cyclocks")'));
    expect(runner, contains('window.Create(L"Cyclocks"'));
    expect(resources, contains('"OriginalFilename", "cyclocks.exe"'));
    expect(resources, contains('"ProductName", "Cyclocks"'));
    expect(resources, contains('"CompanyName", "services.sassysoftware"'));
  });

  test('Apple platforms use the Cyclocks display and bundle names', () {
    final iosInfo = File('ios/Runner/Info.plist').readAsStringSync();
    final iosProject = File(
      'ios/Runner.xcodeproj/project.pbxproj',
    ).readAsStringSync();
    final macosInfo = File(
      'macos/Runner/Configs/AppInfo.xcconfig',
    ).readAsStringSync();
    final macosProject = File(
      'macos/Runner.xcodeproj/project.pbxproj',
    ).readAsStringSync();
    final macosScheme = File(
      'macos/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme',
    ).readAsStringSync();

    expect(iosInfo, contains('<string>Cyclocks</string>'));
    expect(iosProject, contains('services.sassysoftware.cyclocks;'));
    expect(macosInfo, contains('PRODUCT_NAME = cyclocks'));
    expect(macosInfo, contains('services.sassysoftware.cyclocks'));
    expect(macosProject, contains('path = "cyclocks.app"'));
    expect(macosScheme, contains('BuildableName = "cyclocks.app"'));
  });

  test('web install metadata uses the Cyclocks application name', () {
    final index = File('web/index.html').readAsStringSync();
    final manifest =
        jsonDecode(File('web/manifest.json').readAsStringSync())
            as Map<String, dynamic>;

    expect(index, contains('<title>Cyclocks</title>'));
    expect(
      index,
      contains('name="apple-mobile-web-app-title" content="Cyclocks"'),
    );
    expect(manifest['name'], 'Cyclocks');
    expect(manifest['short_name'], 'Cyclocks');
  });
}
