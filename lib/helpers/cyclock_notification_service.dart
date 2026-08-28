import 'dart:async';
import 'dart:isolate';
import 'dart:ui' show IsolateNameServer;

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

const int cyclockStageEndNotificationId = 0;
const int activeCyclockNotificationId = 1001;
const String cyclockSmallIconResource = 'small_icon';
const String activeCyclockNotificationChannelId =
    'active_cyclock_status_channel';
const String pauseCyclockActionId = 'pause_cyclock';
const String resumeCyclockActionId = 'resume_cyclock';

const String _notificationActionPortName = 'cyclocks.notification_action_port';

enum CyclockNotificationAction { pause, resume }

CyclockNotificationAction? cyclockNotificationActionForId(String? actionId) {
  return switch (actionId) {
    pauseCyclockActionId => CyclockNotificationAction.pause,
    resumeCyclockActionId => CyclockNotificationAction.resume,
    _ => null,
  };
}

String formatNotificationDuration(int totalSeconds) {
  final safeSeconds = totalSeconds.clamp(0, 359999);
  final hours = safeSeconds ~/ 3600;
  final minutes = (safeSeconds % 3600) ~/ 60;
  final seconds = safeSeconds % 60;
  final minuteText = minutes.toString().padLeft(2, '0');
  final secondText = seconds.toString().padLeft(2, '0');

  if (hours == 0) return '$minuteText:$secondText';
  return '${hours.toString().padLeft(2, '0')}:$minuteText:$secondText';
}

AndroidNotificationDetails activeCyclockNotificationDetails({
  required bool isPaused,
  required DateTime stageEndTime,
}) {
  final actionId = isPaused ? resumeCyclockActionId : pauseCyclockActionId;
  final actionTitle = isPaused ? 'Resume' : 'Pause';
  final actionIcon = isPaused ? 'ic_play' : 'ic_pause';

  return AndroidNotificationDetails(
    activeCyclockNotificationChannelId,
    'Active Cyclock',
    channelDescription: 'Controls for the currently active Cyclock',
    icon: cyclockSmallIconResource,
    importance: Importance.defaultImportance,
    priority: Priority.defaultPriority,
    styleInformation: const MediaStyleInformation(),
    playSound: false,
    enableVibration: false,
    autoCancel: false,
    ongoing: true,
    onlyAlertOnce: true,
    showWhen: !isPaused,
    when: isPaused ? null : stageEndTime.millisecondsSinceEpoch,
    usesChronometer: !isPaused,
    chronometerCountDown: !isPaused,
    channelShowBadge: false,
    visibility: NotificationVisibility.public,
    category: AndroidNotificationCategory.transport,
    subText: isPaused ? 'Paused' : 'Running',
    actions: <AndroidNotificationAction>[
      AndroidNotificationAction(
        actionId,
        actionTitle,
        icon: DrawableResourceAndroidBitmap(actionIcon),
        cancelNotification: false,
      ),
    ],
  );
}

abstract interface class CyclockNotifications {
  Stream<CyclockNotificationAction> get actions;

  Future<void> showActiveCyclock({
    required String cyclockName,
    required String stageName,
    required int remainingSeconds,
    required DateTime stageEndTime,
    required bool isPaused,
  });

  Future<void> stopActiveCyclock();

  Future<void> scheduleStageEnd({
    required int secondsFromNow,
    required String nextUp,
  });

  Future<void> cancelStageEnd();
}

final CyclockNotificationService cyclockNotificationService =
    CyclockNotificationService();

class CyclockNotificationService implements CyclockNotifications {
  CyclockNotificationService({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  final StreamController<CyclockNotificationAction> _actions =
      StreamController<CyclockNotificationAction>.broadcast();

  ReceivePort? _actionPort;
  StreamSubscription<dynamic>? _actionPortSubscription;
  bool _permissionRequested = false;

  @override
  Stream<CyclockNotificationAction> get actions => _actions.stream;

  Future<void> initialize() async {
    if (!kIsWeb) _registerNotificationActionPort();

    const android = AndroidInitializationSettings(cyclockSmallIconResource);
    const darwin = DarwinInitializationSettings(
      requestSoundPermission: true,
      requestBadgePermission: true,
      requestAlertPermission: true,
    );
    const linux = LinuxInitializationSettings(
      defaultActionName: 'Open notification',
    );
    const settings = InitializationSettings(
      android: android,
      iOS: darwin,
      macOS: darwin,
      linux: linux,
    );

    await _plugin.initialize(
      settings,
      onDidReceiveNotificationResponse: _forwardNotificationAction,
      onDidReceiveBackgroundNotificationResponse:
          cyclockNotificationActionBackground,
    );
  }

  void _registerNotificationActionPort() {
    if (_actionPort != null) return;

    IsolateNameServer.removePortNameMapping(_notificationActionPortName);
    final actionPort = ReceivePort();
    if (!IsolateNameServer.registerPortWithName(
      actionPort.sendPort,
      _notificationActionPortName,
    )) {
      actionPort.close();
      return;
    }

    _actionPort = actionPort;
    _actionPortSubscription = actionPort.listen((dynamic message) {
      final action = cyclockNotificationActionForId(message as String?);
      if (action != null) _actions.add(action);
    });
  }

  Future<void> _requestAndroidPermissionOnce() async {
    if (_permissionRequested || !_isAndroid) return;
    _permissionRequested = true;
    await _androidPlugin?.requestNotificationsPermission();
  }

  @override
  Future<void> showActiveCyclock({
    required String cyclockName,
    required String stageName,
    required int remainingSeconds,
    required DateTime stageEndTime,
    required bool isPaused,
  }) async {
    if (!_isAndroid) return;
    await _requestAndroidPermissionOnce();

    final status = isPaused ? 'Paused' : 'Running';
    final time = formatNotificationDuration(remainingSeconds);
    final details = activeCyclockNotificationDetails(
      isPaused: isPaused,
      stageEndTime: stageEndTime,
    );

    await _androidPlugin?.startForegroundService(
      activeCyclockNotificationId,
      cyclockName,
      '$stageName · $status · $time remaining',
      notificationDetails: details,
      payload: 'active_cyclock',
      startType: AndroidServiceStartType.startNotSticky,
      foregroundServiceTypes: <AndroidServiceForegroundType>{
        AndroidServiceForegroundType.foregroundServiceTypeSpecialUse,
      },
    );
  }

  @override
  Future<void> stopActiveCyclock() async {
    if (!_isAndroid) return;
    await _androidPlugin?.stopForegroundService();
    await _plugin.cancel(activeCyclockNotificationId);
  }

  @override
  Future<void> scheduleStageEnd({
    required int secondsFromNow,
    required String nextUp,
  }) async {
    if (secondsFromNow <= 0) return;

    await _plugin.zonedSchedule(
      cyclockStageEndNotificationId,
      'Timer Finished',
      nextUp,
      tz.TZDateTime.now(tz.local).add(Duration(seconds: secondsFromNow)),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'cyclock_timer_channel',
          'Timer Alerts',
          channelDescription: 'Alerts when a timer finishes',
          icon: cyclockSmallIconResource,
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
        ),
        iOS: DarwinNotificationDetails(
          presentSound: true,
          presentAlert: true,
          presentBanner: true,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  @override
  Future<void> cancelStageEnd() {
    return _plugin.cancel(cyclockStageEndNotificationId);
  }

  Future<bool> areAndroidNotificationsEnabled() async {
    if (!_isAndroid) return false;
    return await _androidPlugin?.areNotificationsEnabled() ?? false;
  }

  Future<bool> canScheduleExactAndroidNotifications() async {
    if (!_isAndroid) return false;
    return await _androidPlugin?.canScheduleExactNotifications() ?? false;
  }

  bool get _isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  AndroidFlutterLocalNotificationsPlugin? get _androidPlugin => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  // Retained for the lifetime of the app. This method is useful for tests and
  // guards against the subscriptions being reported as unused.
  @visibleForTesting
  Future<void> closeActionPort() async {
    await _actionPortSubscription?.cancel();
    _actionPort?.close();
    _actionPort = null;
    IsolateNameServer.removePortNameMapping(_notificationActionPortName);
  }
}

void _forwardNotificationAction(NotificationResponse response) {
  final action = cyclockNotificationActionForId(response.actionId);
  if (action == null) return;

  IsolateNameServer.lookupPortByName(
    _notificationActionPortName,
  )?.send(response.actionId);
}

@pragma('vm:entry-point')
void cyclockNotificationActionBackground(NotificationResponse response) {
  _forwardNotificationAction(response);
}
