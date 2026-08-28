import 'package:cyclocks/helpers/desktop_notification_settings_store.dart';
import 'package:cyclocks/providers/desktop_notification_settings_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_desktop_notification_settings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads, applies, and persists desktop notification types', () async {
    final store = FakeDesktopNotificationSettingsStore(
      snapshot: const DesktopNotificationSettingsSnapshot(
        stepChangesEnabled: false,
        cyclockCompletionEnabled: true,
      ),
    );
    final configurator = FakeDesktopNotificationTypeConfigurator();
    final controller = DesktopNotificationSettingsController(
      store: store,
      configurator: configurator,
    );
    addTearDown(controller.dispose);

    await controller.initialize();

    expect(controller.stepChangesEnabled, isFalse);
    expect(controller.cyclockCompletionEnabled, isTrue);
    expect(configurator.stepChangesEnabled, isFalse);
    expect(configurator.cyclockCompletionEnabled, isTrue);

    await controller.setStepChangesEnabled(true);
    await controller.setCyclockCompletionEnabled(false);

    expect(store.snapshot.stepChangesEnabled, isTrue);
    expect(store.snapshot.cyclockCompletionEnabled, isFalse);
    expect(store.stepChangeWriteCount, 1);
    expect(store.completionWriteCount, 1);
    expect(configurator.stepChangesEnabled, isTrue);
    expect(configurator.cyclockCompletionEnabled, isFalse);
    expect(configurator.configureCount, 3);
  });

  test(
    'shared preferences store keeps both desktop notification types',
    () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        desktopStepChangeNotificationsEnabledKey: false,
      });
      final store = SharedPreferencesDesktopNotificationSettingsStore();

      final initial = await store.load();
      expect(initial.stepChangesEnabled, isFalse);
      expect(initial.cyclockCompletionEnabled, isTrue);

      await store.setStepChangesEnabled(true);
      await store.setCyclockCompletionEnabled(false);

      final saved = await store.load();
      expect(saved.stepChangesEnabled, isTrue);
      expect(saved.cyclockCompletionEnabled, isFalse);
    },
  );
}
