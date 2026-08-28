import 'package:cyclocks/helpers/cyclock_notification_service.dart';
import 'package:cyclocks/helpers/desktop_notification_settings_store.dart';

class FakeDesktopNotificationSettingsStore
    implements DesktopNotificationSettingsStore {
  FakeDesktopNotificationSettingsStore({
    this.snapshot = const DesktopNotificationSettingsSnapshot(
      stepChangesEnabled: true,
    ),
  });

  DesktopNotificationSettingsSnapshot snapshot;
  int stepChangeWriteCount = 0;

  @override
  Future<DesktopNotificationSettingsSnapshot> load() async => snapshot;

  @override
  Future<void> setStepChangesEnabled(bool enabled) async {
    stepChangeWriteCount++;
    snapshot = DesktopNotificationSettingsSnapshot(stepChangesEnabled: enabled);
  }
}

class FakeDesktopNotificationTypeConfigurator
    implements DesktopNotificationTypeConfigurator {
  bool? stepChangesEnabled;
  int configureCount = 0;

  @override
  void configureDesktopNotificationTypes({required bool stepChangesEnabled}) {
    configureCount++;
    this.stepChangesEnabled = stepChangesEnabled;
  }
}
