import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Android floating control declares and requests overlay access', () {
    final manifest = File(
      'android/app/src/main/AndroidManifest.xml',
    ).readAsStringSync();
    final activity = File(
      'android/app/src/main/kotlin/com/example/cyclocks/MainActivity.kt',
    ).readAsStringSync();
    final overlay = File(
      'android/app/src/main/kotlin/com/example/cyclocks/'
      'CyclockFloatingOverlay.kt',
    ).readAsStringSync();

    expect(manifest, contains('android.permission.SYSTEM_ALERT_WINDOW'));
    expect(activity, contains('com.example.cyclocks/floating_overlay'));
    expect(overlay, contains('Settings.canDrawOverlays'));
    expect(overlay, contains('Settings.ACTION_MANAGE_OVERLAY_PERMISSION'));
    expect(overlay, contains('fun openPermissionSettings(activity: Activity)'));
    expect(overlay, contains('TYPE_APPLICATION_OVERLAY'));
  });

  test('floating control distinguishes drag, single tap, and double tap', () {
    final overlay = File(
      'android/app/src/main/kotlin/com/example/cyclocks/'
      'CyclockFloatingOverlay.kt',
    ).readAsStringSync();

    expect(overlay, contains('onSingleTapConfirmed'));
    expect(overlay, contains('togglePlayPause'));
    expect(overlay, contains('onDoubleTap'));
    expect(overlay, contains('openCyclock'));
    expect(overlay, contains('updateViewLayout'));
  });

  test('floating control displays a centered, enlarged session icon', () {
    final overlay = File(
      'android/app/src/main/kotlin/com/example/cyclocks/'
      'CyclockFloatingOverlay.kt',
    ).readAsStringSync();

    expect(overlay, contains('OVERLAY_DIAMETER_DP = 64'));
    expect(overlay, contains('OVERLAY_ICON_SIZE_DP = 36'));
    expect(overlay, contains('ImageView.ScaleType.FIT_CENTER'));
    expect(
      overlay,
      contains('FrameLayout.LayoutParams(iconSize, iconSize, Gravity.CENTER)'),
    );
  });
}
