import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/helpers/android_permission_gateway.dart';
import 'package:cyclocks/providers/android_permission_controller.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_android_permission_gateway.dart';

void main() {
  late AppDatabase database;
  late FakeAndroidPermissionGateway gateway;
  late AndroidPermissionController controller;

  setUp(() async {
    database = AppDatabase.namedConstructorForTestingOnly(
      NativeDatabase.memory(),
    );
    gateway = FakeAndroidPermissionGateway();
    controller = AndroidPermissionController(
      database: database,
      gateway: gateway,
    );
    await controller.initialize();
  });

  tearDown(() async {
    controller.dispose();
    await database.close();
  });

  test('checks Android permissions and the overlay decision at startup', () {
    expect(gateway.loadCount, 1);
    expect(controller.notificationsGranted, isTrue);
    expect(controller.overlayGranted, isFalse);
    expect(controller.exactAlarmsGranted, isTrue);
    expect(controller.overlayPermissionRequestAccepted, isNull);
    expect(controller.shouldPromptForOverlayPermission, isTrue);
  });

  test('Not now prevents future overlay prompts', () async {
    await controller.recordOverlayPermissionResponse(accepted: false);
    await controller.refresh();

    expect(controller.overlayPermissionRequestAccepted, isFalse);
    expect(controller.shouldPromptForOverlayPermission, isFalse);
    expect(
      await database.appSettingsDao
          .getAndroidOverlayPermissionRequestAccepted(),
      isFalse,
    );
  });

  test(
    'Open settings prompts again while overlay access remains denied',
    () async {
      await controller.recordOverlayPermissionResponse(accepted: true);
      await controller.refresh();

      expect(controller.overlayPermissionRequestAccepted, isTrue);
      expect(controller.shouldPromptForOverlayPermission, isTrue);
    },
  );

  test(
    'granted overlay access suppresses the prompt regardless of row',
    () async {
      gateway.snapshot = const AndroidPermissionSnapshot(
        notificationsGranted: true,
        overlayGranted: true,
        exactAlarmsGranted: true,
      );
      await controller.refresh();

      expect(controller.overlayGranted, isTrue);
      expect(controller.shouldPromptForOverlayPermission, isFalse);
    },
  );

  test('opens the user-manageable permission settings screens', () async {
    await controller.openNotificationPermissionSettings();
    await controller.openOverlayPermissionSettings();

    expect(gateway.openNotificationSettingsCount, 1);
    expect(gateway.openOverlaySettingsCount, 1);
  });
}
