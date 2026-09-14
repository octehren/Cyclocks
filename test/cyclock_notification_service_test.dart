import 'dart:io';
import 'dart:ui' as ui;

import 'package:cyclocks/helpers/cyclock_notification_service.dart';
import 'package:cyclocks/helpers/cyclocks_icon_assets.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/services.dart';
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

    test('formats desktop step notifications with position and no sound', () {
      expect(
        desktopCyclockNotificationBody(
          stageName: 'Focus',
          stageIndex: 0,
          stageCount: 6,
        ),
        'Focus · 1 out of 6',
      );

      final details = desktopCyclockNotificationDetails();
      expect(details.macOS?.presentAlert, isTrue);
      expect(details.macOS?.presentBanner, isTrue);
      expect(details.macOS?.presentList, isTrue);
      expect(details.macOS?.presentSound, isFalse);
      expect(details.linux?.suppressSound, isTrue);
      expect(details.linux?.transient, isTrue);
      expect(details.linux?.timeout.value, 5000);
      expect(details.linux?.icon, isA<AssetsLinuxIcon>());
      expect(details.linux?.icon?.content, cyclocksLinuxIconAsset);
      expect(details.windows?.audio?.isSilent, isTrue);
      expect(details.windows?.duration, WindowsNotificationDuration.short);
      expect(details.windows?.images, hasLength(1));
      final windowsImage = details.windows!.images.single;
      expect(
        windowsImage.uri,
        WindowsImage.getAssetUri(cyclocksWindowsIconAsset),
      );
      expect(windowsImage.altText, 'Cyclocks');
      expect(windowsImage.placement, WindowsImagePlacement.appLogoOverride);
    });

    test('keeps Android exact-alert details silent without changing iOS', () {
      final details = stageEndNotificationDetails();

      expect(details.android?.channelId, stageEndNotificationChannelId);
      expect(details.android?.playSound, isFalse);
      expect(details.android?.importance, Importance.max);
      expect(details.iOS?.presentSound, isTrue);
      expect(details.iOS?.presentAlert, isTrue);
    });
  });

  test('macOS posts once per allowed Cyclock step transition', () async {
    const channel = MethodChannel('dexterous.com/flutter/local_notifications');
    final calls = <MethodCall>[];
    var alertsAllowed = true;
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    MacOSFlutterLocalNotificationsPlugin.registerWith();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          calls.add(call);
          return switch (call.method) {
            // macOS reports the authorization result here, not whether its
            // notification backend was initialized.
            'initialize' => false,
            'checkPermissions' => <String, bool>{
              'isEnabled': alertsAllowed,
              'isAlertEnabled': alertsAllowed,
            },
            _ => null,
          };
        });
    final service = CyclockNotificationService();
    addTearDown(() async {
      await service.closeActionPort();
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
      debugDefaultTargetPlatformOverride = null;
    });
    await service.initialize();

    Future<void> showStep(int stageIndex, String stageName) {
      return service.showActiveCyclock(
        cyclockName: 'Writing',
        stageName: stageName,
        stageIndex: stageIndex,
        stageCount: 6,
        cycleIndex: 0,
        remainingSeconds: 30,
        stageEndTime: DateTime(2026),
        isPaused: false,
      );
    }

    await service.scheduleStageEnd(secondsFromNow: 30, nextUp: 'Focus');
    await showStep(0, 'Warm up');
    await showStep(0, 'Warm up');
    await showStep(1, 'Focus');
    alertsAllowed = false;
    await showStep(2, 'Rest');
    alertsAllowed = true;
    service.configureDesktopNotificationTypes(stepChangesEnabled: false);
    await showStep(3, 'Review');

    final showCalls = calls.where((call) => call.method == 'show').toList();
    expect(calls.where((call) => call.method == 'zonedSchedule'), isEmpty);
    expect(showCalls, hasLength(2));
    expect(showCalls.first.arguments, containsPair('title', 'Writing'));
    expect(
      showCalls.first.arguments,
      containsPair('body', 'Warm up · 1 out of 6'),
    );
    expect(
      showCalls.last.arguments,
      containsPair('body', 'Focus · 2 out of 6'),
    );
  });

  test('desktop notification artwork is declared as a Flutter asset', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();

    expect(pubspec, contains('- assets/icon/platforms/'));
    expect(File(cyclocksLinuxIconAsset).existsSync(), isTrue);
    expect(File(cyclocksWindowsIconAsset).existsSync(), isTrue);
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
    final androidGradle = _gradleBlock(appGradle, 'android');

    expect(keepResources, contains('@drawable/small_icon'));
    expect(keepResources, contains('@drawable/ic_play'));
    expect(keepResources, contains('@drawable/ic_pause'));
    expect(proguardRules, contains('-keepattributes Signature'));
    expect(
      proguardRules,
      contains('extends com.google.gson.reflect.TypeToken'),
    );
    expect(androidGradle, contains('signingConfigs {'));
    expect(androidGradle, contains('buildTypes {'));
    expect(
      androidGradle,
      contains('signingConfig = signingConfigs.getByName("release")'),
    );
    expect(androidGradle, contains('"proguard-rules.pro"'));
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

String _gradleBlock(String source, String name) {
  final declaration = source.indexOf('$name {');
  if (declaration == -1) throw StateError('Missing $name Gradle block');

  final openingBrace = source.indexOf('{', declaration);
  var depth = 0;
  for (var index = openingBrace; index < source.length; index++) {
    switch (source[index]) {
      case '{':
        depth++;
      case '}':
        depth--;
        if (depth == 0) return source.substring(openingBrace + 1, index);
    }
  }

  throw StateError('Unclosed $name Gradle block');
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
