import 'package:shared_preferences/shared_preferences.dart';

const String desktopStepChangeNotificationsEnabledKey =
    'desktop_step_change_notifications_enabled';
const String desktopCyclockCompletionNotificationsEnabledKey =
    'desktop_cyclock_completion_notifications_enabled';

class DesktopNotificationSettingsSnapshot {
  const DesktopNotificationSettingsSnapshot({
    required this.stepChangesEnabled,
    required this.cyclockCompletionEnabled,
  });

  final bool stepChangesEnabled;
  final bool cyclockCompletionEnabled;
}

abstract interface class DesktopNotificationSettingsStore {
  Future<DesktopNotificationSettingsSnapshot> load();

  Future<void> setStepChangesEnabled(bool enabled);

  Future<void> setCyclockCompletionEnabled(bool enabled);
}

class SharedPreferencesDesktopNotificationSettingsStore
    implements DesktopNotificationSettingsStore {
  @override
  Future<DesktopNotificationSettingsSnapshot> load() async {
    final preferences = await SharedPreferences.getInstance();
    return DesktopNotificationSettingsSnapshot(
      stepChangesEnabled:
          preferences.getBool(desktopStepChangeNotificationsEnabledKey) ?? true,
      cyclockCompletionEnabled:
          preferences.getBool(
            desktopCyclockCompletionNotificationsEnabledKey,
          ) ??
          true,
    );
  }

  @override
  Future<void> setStepChangesEnabled(bool enabled) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool(
      desktopStepChangeNotificationsEnabledKey,
      enabled,
    );
  }

  @override
  Future<void> setCyclockCompletionEnabled(bool enabled) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool(
      desktopCyclockCompletionNotificationsEnabledKey,
      enabled,
    );
  }
}
