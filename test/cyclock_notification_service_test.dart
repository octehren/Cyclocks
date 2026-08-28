import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:cyclocks/helpers/cyclock_notification_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('active Cyclock notification', () {
    final stageEnd = DateTime.fromMillisecondsSinceEpoch(1234567890000);

    test(
      'uses media styling, the small icon, and a pause action while running',
      () {
        final details = activeCyclockNotificationDetails(
          isPaused: false,
          stageEndTime: stageEnd,
        );

        expect(details.icon, cyclockSmallIconResource);
        expect(details.channelId, activeCyclockNotificationChannelId);
        expect(details.importance, Importance.defaultImportance);
        expect(details.priority, Priority.defaultPriority);
        expect(details.playSound, isFalse);
        expect(details.enableVibration, isFalse);
        expect(details.silent, isFalse);
        expect(details.styleInformation, isA<MediaStyleInformation>());
        expect(details.ongoing, isTrue);
        expect(details.autoCancel, isFalse);
        expect(details.onlyAlertOnce, isTrue);
        expect(details.usesChronometer, isTrue);
        expect(details.chronometerCountDown, isTrue);
        expect(details.when, stageEnd.millisecondsSinceEpoch);
        expect(details.actions, hasLength(1));

        final action = details.actions!.single;
        expect(action.id, pauseCyclockActionId);
        expect(action.title, 'Pause');
        expect(action.showsUserInterface, isFalse);
        expect(action.cancelNotification, isFalse);
        expect(action.icon!.data, 'ic_pause');
      },
    );

    test('switches to a resume action and freezes the time while paused', () {
      final details = activeCyclockNotificationDetails(
        isPaused: true,
        stageEndTime: stageEnd,
      );

      expect(details.showWhen, isFalse);
      expect(details.when, isNull);
      expect(details.usesChronometer, isFalse);
      expect(details.chronometerCountDown, isFalse);

      final action = details.actions!.single;
      expect(action.id, resumeCyclockActionId);
      expect(action.title, 'Resume');
      expect(action.icon!.data, 'ic_play');
    });

    test('maps only supported notification actions', () {
      expect(
        cyclockNotificationActionForId(pauseCyclockActionId),
        CyclockNotificationAction.pause,
      );
      expect(
        cyclockNotificationActionForId(resumeCyclockActionId),
        CyclockNotificationAction.resume,
      );
      expect(cyclockNotificationActionForId('unknown'), isNull);
      expect(cyclockNotificationActionForId(null), isNull);
    });

    test('formats remaining time for the notification body', () {
      expect(formatNotificationDuration(-1), '00:00');
      expect(formatNotificationDuration(65), '01:05');
      expect(formatNotificationDuration(3661), '01:01:01');
    });
  });

  test('Android registers notification actions and the foreground service', () {
    final manifest = File(
      'android/app/src/main/AndroidManifest.xml',
    ).readAsStringSync();

    expect(manifest, contains('android.permission.POST_NOTIFICATIONS'));
    expect(manifest, contains('android.permission.USE_EXACT_ALARM'));
    expect(
      manifest,
      isNot(contains('android.permission.SCHEDULE_EXACT_ALARM')),
    );
    expect(manifest, contains('android.permission.FOREGROUND_SERVICE'));
    expect(manifest, contains('android:foregroundServiceType="specialUse"'));
    expect(manifest, contains('ActionBroadcastReceiver'));
    expect(manifest, contains('ScheduledNotificationReceiver'));
    expect(manifest, contains('ScheduledNotificationBootReceiver'));
  });

  test('Android release keeps notification resources and Gson metadata', () {
    final keepResources = File(
      'android/app/src/main/res/raw/keep.xml',
    ).readAsStringSync();
    final proguardRules = File(
      'android/app/proguard-rules.pro',
    ).readAsStringSync();
    final appGradle = File('android/app/build.gradle.kts').readAsStringSync();

    expect(keepResources, contains('@drawable/small_icon'));
    expect(keepResources, contains('@drawable/ic_play'));
    expect(keepResources, contains('@drawable/ic_pause'));
    expect(proguardRules, contains('-keepattributes Signature'));
    expect(
      proguardRules,
      contains('extends com.google.gson.reflect.TypeToken'),
    );
    expect(appGradle, contains('"proguard-rules.pro"'));
  });

  test('Android packages a large status icon at every density', () async {
    const expectedSizes = <String, int>{
      'mdpi': 24,
      'hdpi': 36,
      'xhdpi': 48,
      'xxhdpi': 72,
      'xxxhdpi': 96,
    };

    for (final entry in expectedSizes.entries) {
      final icon = File(
        'android/app/src/main/res/drawable-${entry.key}/small_icon.png',
      );
      expect(icon.existsSync(), isTrue, reason: '${entry.key} icon is missing');
      expect(icon.lengthSync(), greaterThan(0));
      final bytes = icon.readAsBytesSync();
      final pngData = ByteData.sublistView(bytes);
      expect(pngData.getUint32(16), entry.value);
      expect(pngData.getUint32(20), entry.value);

      final bounds = await _visibleBounds(icon);
      expect(
        bounds.width,
        greaterThanOrEqualTo((entry.value * 0.9).floor()),
        reason: '${entry.key} status glyph is too narrow',
      );
      expect(
        bounds.height,
        greaterThanOrEqualTo((entry.value * 0.7).floor()),
        reason: '${entry.key} status glyph is too short',
      );
    }

    expect(
      File('assets/icon/platforms/android_small.png').existsSync(),
      isTrue,
    );
    expect(
      File('android/app/src/main/res/drawable/ic_play.xml').existsSync(),
      isTrue,
    );
    expect(
      File('android/app/src/main/res/drawable/ic_pause.xml').existsSync(),
      isTrue,
    );
  });
}

Future<({int width, int height})> _visibleBounds(File icon) async {
  final codec = await ui.instantiateImageCodec(icon.readAsBytesSync());
  final frame = await codec.getNextFrame();
  final image = frame.image;
  final pixels = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
  if (pixels == null) throw StateError('Could not decode ${icon.path}');

  var left = image.width;
  var top = image.height;
  var right = -1;
  var bottom = -1;
  for (var y = 0; y < image.height; y++) {
    for (var x = 0; x < image.width; x++) {
      final alpha = pixels.getUint8((y * image.width + x) * 4 + 3);
      if (alpha < 8) continue;
      if (x < left) left = x;
      if (x > right) right = x;
      if (y < top) top = y;
      if (y > bottom) bottom = y;
    }
  }

  image.dispose();
  codec.dispose();
  if (right < left || bottom < top) return (width: 0, height: 0);
  return (width: right - left + 1, height: bottom - top + 1);
}
