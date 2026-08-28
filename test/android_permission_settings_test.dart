import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Android routes user-manageable permissions to system settings', () {
    final activity = File(
      'android/app/src/main/kotlin/com/example/cyclocks/MainActivity.kt',
    ).readAsStringSync();
    final dartSettings = File(
      'lib/helpers/android_permission_settings.dart',
    ).readAsStringSync();

    expect(activity, contains('Settings.ACTION_APP_NOTIFICATION_SETTINGS'));
    expect(activity, contains('openOverlayPermissionSettings'));
    expect(activity, contains('Settings.ACTION_APPLICATION_DETAILS_SETTINGS'));
    expect(dartSettings, contains('com.example.cyclocks/android_permissions'));
  });
}
