import 'dart:async';
import 'dart:isolate';
import 'dart:ui' show IsolateNameServer, Locale;

import 'package:cyclocks/helpers/cyclocks_icon_assets.dart';
import 'package:cyclocks/l10n/l10n.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

const int cyclockStageEndNotificationId = 0;
const int activeCyclockNotificationId = 1001;
const int desktopCyclockStepNotificationId = 1002;
const String cyclockSmallIconResource = 'small_icon';
const String activeCyclockNotificationChannelId =
    'active_cyclock_status_channel';
const String stageEndNotificationChannelId = 'cyclock_timer_alerts_silent_v2';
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
  AppLocalizations? localizations,
}) {
  final l10n = localizations ?? englishLocalizations;
  final safeCount = stageCount < 1 ? 1 : stageCount;
  final safeIndex = (stageIndex + 1).clamp(1, safeCount);
  return '$stageName · ${l10n.outOf(safeIndex, safeCount)}';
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
    linux: LinuxNotificationDetails(
      icon: AssetsLinuxIcon(cyclocksLinuxIconAsset),
      timeout: LinuxNotificationTimeout.fromDuration(
        const Duration(seconds: 5),
      ),
      suppressSound: true,
      transient: true,
    ),
    windows: WindowsNotificationDetails(
      audio: WindowsNotificationAudio.silent(),
      duration: WindowsNotificationDuration.short,
      images: <WindowsImage>[
        WindowsImage(
          WindowsImage.getAssetUri(cyclocksWindowsIconAsset),
          altText: 'Cyclocks',
          placement: WindowsImagePlacement.appLogoOverride,
        ),
      ],
    ),
  );
}

NotificationDetails stageEndNotificationDetails({
  AppLocalizations? localizations,
}) {
  final l10n = localizations ?? englishLocalizations;
  return NotificationDetails(
    android: AndroidNotificationDetails(
      stageEndNotificationChannelId,
      l10n.timerAlerts,
      channelDescription: l10n.timerAlertsDescription,
      icon: cyclockSmallIconResource,
      importance: Importance.max,
      priority: Priority.high,
      // TimerEngine plays the selected cue. Keeping this exact notification
      // silent prevents Android from adding its channel sound at the same
      // transition. A new channel ID is required because channel sound is an
      // immutable Android setting.
      playSound: false,
    ),
    // iOS keeps its existing scheduled-alert sound because background Dart
    // execution is not guaranteed there. The reported duplicate is Android-
    // specific.
    iOS: const DarwinNotificationDetails(
      presentSound: true,
      presentAlert: true,
      presentBanner: true,
    ),
  );
}

AndroidNotificationDetails activeCyclockNotificationDetails({
  required bool isPaused,
  required DateTime stageEndTime,
  AppLocalizations? localizations,
}) {
  final l10n = localizations ?? englishLocalizations;
  final actionId = isPaused ? resumeCyclockActionId : pauseCyclockActionId;
  final actionTitle = isPaused ? l10n.resume : l10n.pause;
  final actionIcon = isPaused ? 'ic_play' : 'ic_pause';

  return AndroidNotificationDetails(
    activeCyclockNotificationChannelId,
    l10n.activeCyclock,
    channelDescription: l10n.activeCyclockChannelDescription,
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
    subText: isPaused ? l10n.paused : l10n.running,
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

  Future<void> scheduleStageEnd({
    required int secondsFromNow,
    required String nextUp,
  });

  Future<void> cancelStageEnd();
}

abstract interface class DesktopNotificationTypeConfigurator {
  void configureDesktopNotificationTypes({required bool stepChangesEnabled});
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
  AppLocalizations _localizations = englishLocalizations;

  void configureLocale(Locale locale) {
    _localizations = lookupAppLocalizations(locale);
  }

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
    final linux = LinuxInitializationSettings(
      defaultActionName: _localizations.openNotification,
    );
    const windows = WindowsInitializationSettings(
      appName: 'Cyclocks',
      appUserModelId: 'Cyclocks.Cyclocks.Desktop.1',
      guid: '4f4b9f7e-4d44-4ebc-bc28-9782f850c191',
    );
    final settings = InitializationSettings(
      android: android,
      iOS: darwin,
      macOS: darwin,
      linux: linux,
      windows: windows,
    );

    try {
      final initialized = await _plugin.initialize(
        settings: settings,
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

    final status = isPaused ? _localizations.paused : _localizations.running;
    final time = formatNotificationDuration(remainingSeconds);
    final details = activeCyclockNotificationDetails(
      isPaused: isPaused,
      stageEndTime: stageEndTime,
      localizations: _localizations,
    );

    await _androidPlugin?.startForegroundService(
      id: activeCyclockNotificationId,
      title: cyclockName,
      body: '$stageName · $status · ${_localizations.timeRemaining(time)}',
      notificationDetails: details,
      payload: 'active_cyclock',
      startType: AndroidServiceStartType.startNotSticky,
      foregroundServiceTypes: <AndroidServiceForegroundType>{
        AndroidServiceForegroundType.foregroundServiceTypeSpecialUse,
      },
    );
  }

  @override
  void configureDesktopNotificationTypes({required bool stepChangesEnabled}) {
    _desktopStepChangesEnabled = stepChangesEnabled;
  }

  @override
  Future<void> stopActiveCyclock() async {
    if (_isAndroid) {
      await _androidPlugin?.stopForegroundService();
      await _plugin.cancel(id: activeCyclockNotificationId);
      return;
    }

    if (_isDesktop) {
      _lastDesktopStepKey = null;
      await _plugin.cancel(id: desktopCyclockStepNotificationId);
    }
  }

  @override
  Future<void> scheduleStageEnd({
    required int secondsFromNow,
    required String nextUp,
  }) async {
    // Desktop delivery is driven by immediate step-change notifications. Keep
    // scheduled stage-end alarms scoped to mobile.
    if (_isDesktop || secondsFromNow <= 0) return;

    await _plugin.zonedSchedule(
      id: cyclockStageEndNotificationId,
      title: _localizations.timerFinished,
      body: nextUp,
      scheduledDate: tz.TZDateTime.now(
        tz.local,
      ).add(Duration(seconds: secondsFromNow)),
      notificationDetails: stageEndNotificationDetails(
        localizations: _localizations,
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  @override
  Future<void> cancelStageEnd() {
    return _plugin.cancel(id: cyclockStageEndNotificationId);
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
      id: desktopCyclockStepNotificationId,
      title: cyclockName,
      body: desktopCyclockNotificationBody(
        stageName: stageName,
        stageIndex: stageIndex,
        stageCount: stageCount,
        localizations: _localizations,
      ),
      notificationDetails: desktopCyclockNotificationDetails(),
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
