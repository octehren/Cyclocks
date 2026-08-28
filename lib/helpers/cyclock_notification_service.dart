import 'dart:async';
import 'dart:isolate';
import 'dart:ui' show IsolateNameServer;

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

const int cyclockStageEndNotificationId = 0;
const int activeCyclockNotificationId = 1001;
const int desktopCyclockStepNotificationId = 1002;
const int desktopCyclockCompleteNotificationId = 1003;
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

String desktopCyclockNotificationBody({
  required String stageName,
  required int stageIndex,
  required int stageCount,
}) {
  final safeCount = stageCount < 1 ? 1 : stageCount;
  final safeIndex = (stageIndex + 1).clamp(1, safeCount);
  return '$stageName · $safeIndex out of $safeCount';
}

String desktopCyclockCompleteNotificationBody(int stageCount) {
  final safeCount = stageCount < 0 ? 0 : stageCount;
  final stepLabel = safeCount == 1 ? 'step' : 'steps';
  return 'Cyclock complete · $safeCount $stepLabel finished';
}

NotificationDetails desktopCyclockNotificationDetails() {
  return NotificationDetails(
    macOS: const DarwinNotificationDetails(
      presentAlert: true,
      presentBanner: true,
      presentList: true,
      presentSound: false,
      threadIdentifier: 'active_cyclock_step',
    ),
    linux: const LinuxNotificationDetails(suppressSound: true, transient: true),
    windows: WindowsNotificationDetails(
      audio: WindowsNotificationAudio.silent(),
      duration: WindowsNotificationDuration.short,
    ),
  );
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
    required int stageIndex,
    required int stageCount,
    required int cycleIndex,
    required int remainingSeconds,
    required DateTime stageEndTime,
    required bool isPaused,
  });

  Future<void> stopActiveCyclock();

  Future<void> showCyclockComplete({
    required String cyclockName,
    required int stageCount,
  });

  Future<void> scheduleStageEnd({
    required int secondsFromNow,
    required String nextUp,
  });

  Future<void> cancelStageEnd();
}

abstract interface class DesktopNotificationTypeConfigurator {
  void configureDesktopNotificationTypes({
    required bool stepChangesEnabled,
    required bool cyclockCompletionEnabled,
  });
}

final CyclockNotificationService cyclockNotificationService =
    CyclockNotificationService();

class CyclockNotificationService
    implements CyclockNotifications, DesktopNotificationTypeConfigurator {
  CyclockNotificationService({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  final StreamController<CyclockNotificationAction> _actions =
      StreamController<CyclockNotificationAction>.broadcast();

  ReceivePort? _actionPort;
  StreamSubscription<dynamic>? _actionPortSubscription;
  bool _permissionRequested = false;
  bool _initializationSucceeded = false;
  String? _lastDesktopStepKey;
  bool _desktopStepChangesEnabled = true;
  bool _desktopCyclockCompletionEnabled = true;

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
    const windows = WindowsInitializationSettings(
      appName: 'Cyclocks',
      appUserModelId: 'Cyclocks.Cyclocks.Desktop.1',
      guid: '4f4b9f7e-4d44-4ebc-bc28-9782f850c191',
    );
    const settings = InitializationSettings(
      android: android,
      iOS: darwin,
      macOS: darwin,
      linux: linux,
      windows: windows,
    );

    try {
      final initialized = await _plugin.initialize(
        settings,
        onDidReceiveNotificationResponse: _forwardNotificationAction,
        onDidReceiveBackgroundNotificationResponse:
            cyclockNotificationActionBackground,
      );
      // On macOS, a false result reports denied notification authorization;
      // the native backend itself is still initialized and can be used after
      // the user grants permission later.
      _initializationSucceeded = _isMacOS || (initialized ?? false);
    } catch (error) {
      if (!_isDesktop) rethrow;
      _initializationSucceeded = false;
      debugPrint('Desktop notification initialization error: $error');
    }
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
    required int stageIndex,
    required int stageCount,
    required int cycleIndex,
    required int remainingSeconds,
    required DateTime stageEndTime,
    required bool isPaused,
  }) async {
    if (_isDesktop) {
      if (!_desktopStepChangesEnabled) return;
      await _showDesktopCyclockStep(
        cyclockName: cyclockName,
        stageName: stageName,
        stageIndex: stageIndex,
        stageCount: stageCount,
        cycleIndex: cycleIndex,
      );
      return;
    }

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
  Future<void> showCyclockComplete({
    required String cyclockName,
    required int stageCount,
  }) async {
    if (!_isDesktop ||
        !_desktopCyclockCompletionEnabled ||
        !await areDesktopVisualNotificationsAvailable()) {
      return;
    }

    await _plugin.show(
      desktopCyclockCompleteNotificationId,
      cyclockName,
      desktopCyclockCompleteNotificationBody(stageCount),
      desktopCyclockNotificationDetails(),
      payload: 'cyclock_complete',
    );
  }

  @override
  void configureDesktopNotificationTypes({
    required bool stepChangesEnabled,
    required bool cyclockCompletionEnabled,
  }) {
    _desktopStepChangesEnabled = stepChangesEnabled;
    _desktopCyclockCompletionEnabled = cyclockCompletionEnabled;
  }

  @override
  Future<void> stopActiveCyclock() async {
    if (_isAndroid) {
      await _androidPlugin?.stopForegroundService();
      await _plugin.cancel(activeCyclockNotificationId);
      return;
    }

    if (_isDesktop) {
      _lastDesktopStepKey = null;
      await _plugin.cancel(desktopCyclockStepNotificationId);
    }
  }

  @override
  Future<void> scheduleStageEnd({
    required int secondsFromNow,
    required String nextUp,
  }) async {
    // Desktop delivery is driven by the user-configurable immediate step and
    // completion types. Keep scheduled stage-end alarms scoped to mobile.
    if (_isDesktop || secondsFromNow <= 0) return;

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

  bool get isDesktopPlatform => _isDesktop;

  String? get desktopPlatformName => switch (defaultTargetPlatform) {
    TargetPlatform.macOS when !kIsWeb => 'macOS',
    TargetPlatform.linux when !kIsWeb => 'Linux',
    TargetPlatform.windows when !kIsWeb => 'Windows',
    _ => null,
  };

  bool get canRequestDesktopNotificationPermission => _isMacOS;

  Future<bool> areDesktopVisualNotificationsAvailable() async {
    if (!_isDesktop || !_initializationSucceeded) return false;

    if (_isMacOS) {
      final permissions = await _macOSPlugin?.checkPermissions();
      return permissions?.isEnabled == true &&
          permissions?.isAlertEnabled == true;
    }

    if (_isLinux) {
      final capabilities = await _linuxPlugin?.getCapabilities();
      return capabilities?.body == true;
    }

    // Windows has no per-app runtime notification permission. A successful
    // initialization means Cyclocks can submit a toast; Windows still applies
    // the user's system notification and Focus settings when displaying it.
    return _isWindows;
  }

  Future<bool> requestDesktopNotificationPermission() async {
    if (!_isMacOS) return areDesktopVisualNotificationsAvailable();
    await _macOSPlugin?.requestPermissions(alert: true);
    return areDesktopVisualNotificationsAvailable();
  }

  Future<void> _showDesktopCyclockStep({
    required String cyclockName,
    required String stageName,
    required int stageIndex,
    required int stageCount,
    required int cycleIndex,
  }) async {
    final stepKey =
        '$cyclockName\u0000$stageName\u0000$stageIndex\u0000$stageCount'
        '\u0000$cycleIndex';
    if (_lastDesktopStepKey == stepKey ||
        !await areDesktopVisualNotificationsAvailable()) {
      return;
    }

    await _plugin.show(
      desktopCyclockStepNotificationId,
      cyclockName,
      desktopCyclockNotificationBody(
        stageName: stageName,
        stageIndex: stageIndex,
        stageCount: stageCount,
      ),
      desktopCyclockNotificationDetails(),
      payload: 'active_cyclock_step',
    );
    _lastDesktopStepKey = stepKey;
  }

  bool get _isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  bool get _isMacOS => !kIsWeb && defaultTargetPlatform == TargetPlatform.macOS;

  bool get _isLinux => !kIsWeb && defaultTargetPlatform == TargetPlatform.linux;

  bool get _isWindows =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.windows;

  bool get _isDesktop => _isMacOS || _isLinux || _isWindows;

  AndroidFlutterLocalNotificationsPlugin? get _androidPlugin => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  MacOSFlutterLocalNotificationsPlugin? get _macOSPlugin => _plugin
      .resolvePlatformSpecificImplementation<
        MacOSFlutterLocalNotificationsPlugin
      >();

  LinuxFlutterLocalNotificationsPlugin? get _linuxPlugin => _plugin
      .resolvePlatformSpecificImplementation<
        LinuxFlutterLocalNotificationsPlugin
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
