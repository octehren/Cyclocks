import 'package:cyclocks/helpers/cyclock_notification_service.dart';
import 'package:cyclocks/helpers/desktop_notification_settings_store.dart';

class FakeDesktopNotificationSettingsStore
    implements DesktopNotificationSettingsStore {
  FakeDesktopNotificationSettingsStore({
    this.snapshot = const DesktopNotificationSettingsSnapshot(
      stepChangesEnabled: true,
      cyclockCompletionEnabled: true,
    ),
  });

  DesktopNotificationSettingsSnapshot snapshot;
  int stepChangeWriteCount = 0;
  int completionWriteCount = 0;

  @override
  Future<DesktopNotificationSettingsSnapshot> load() async => snapshot;

  @override
  Future<void> setStepChangesEnabled(bool enabled) async {
    stepChangeWriteCount++;
    snapshot = DesktopNotificationSettingsSnapshot(
      stepChangesEnabled: enabled,
      cyclockCompletionEnabled: snapshot.cyclockCompletionEnabled,
    );
  }

  @override
  Future<void> setCyclockCompletionEnabled(bool enabled) async {
    completionWriteCount++;
    snapshot = DesktopNotificationSettingsSnapshot(
      stepChangesEnabled: snapshot.stepChangesEnabled,
      cyclockCompletionEnabled: enabled,
    );
  }
}

class FakeDesktopNotificationTypeConfigurator
    implements DesktopNotificationTypeConfigurator {
  bool? stepChangesEnabled;
  bool? cyclockCompletionEnabled;
  int configureCount = 0;

  @override
  void configureDesktopNotificationTypes({
    required bool stepChangesEnabled,
    required bool cyclockCompletionEnabled,
  }) {
    configureCount++;
    this.stepChangesEnabled = stepChangesEnabled;
    this.cyclockCompletionEnabled = cyclockCompletionEnabled;
  }
}
