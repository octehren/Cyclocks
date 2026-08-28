import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/helpers/android_permission_gateway.dart';
import 'package:cyclocks/helpers/desktop_notification_permission_gateway.dart';
import 'package:cyclocks/presentation/screens/settings_screen.dart';
import 'package:cyclocks/providers/android_permission_controller.dart';
import 'package:cyclocks/providers/desktop_notification_permission_controller.dart';
import 'package:cyclocks/providers/desktop_notification_settings_controller.dart';
import 'package:cyclocks/providers/settings_provider.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_android_permission_gateway.dart';
import 'support/fake_desktop_notification_permission_gateway.dart';
import 'support/fake_desktop_notification_settings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  testWidgets('Android settings show and refresh explained permissions', (
    tester,
  ) async {
    final database = AppDatabase.namedConstructorForTestingOnly(
      NativeDatabase.memory(),
    );
    final gateway = FakeAndroidPermissionGateway(
      snapshot: const AndroidPermissionSnapshot(
        notificationsGranted: true,
        overlayGranted: false,
        exactAlarmsGranted: true,
      ),
    );
    final permissions = AndroidPermissionController(
      database: database,
      gateway: gateway,
    );
    final desktopPermissions = DesktopNotificationPermissionController(
      gateway: FakeDesktopNotificationPermissionGateway(supported: false),
    );
    final notificationSettings = await _createNotificationSettings();
    addTearDown(() async {
      permissions.dispose();
      desktopPermissions.dispose();
      notificationSettings.dispose();
      await database.close();
    });
    await permissions.initialize();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => SettingsProvider()),
          ChangeNotifierProvider.value(value: permissions),
          ChangeNotifierProvider.value(value: desktopPermissions),
          ChangeNotifierProvider.value(value: notificationSettings),
        ],
        child: MaterialApp(home: SettingsScreen(database: database)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('General'), findsOneWidget);
    expect(find.text('Permissions'), findsOneWidget);
    expect(find.text('Notifications'), findsNothing);
    await tester.tap(find.text('Permissions'));
    await tester.pumpAndSettle();

    expect(gateway.loadCount, 2);
    expect(find.byKey(const Key('androidPermissionsTab')), findsOneWidget);
    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Display over other apps'), findsOneWidget);
    expect(
      find.textContaining('active Cyclock status-bar icon'),
      findsOneWidget,
    );
    expect(find.textContaining('optional floating Cyclock'), findsOneWidget);
    expect(find.textContaining('can be granted or revoked'), findsOneWidget);
    expect(
      tester
          .widget<Text>(find.byKey(const Key('notificationPermissionStatus')))
          .data,
      'Granted',
    );
    expect(
      tester
          .widget<Text>(find.byKey(const Key('overlayPermissionStatus')))
          .data,
      'Not granted',
    );

    for (final key in const [
      Key('manageNotificationPermission'),
      Key('manageOverlayPermission'),
    ]) {
      final link = find.byKey(key);
      await tester.ensureVisible(link);
      await tester.tap(link);
      await tester.pumpAndSettle();
    }

    final permissionList = find.descendant(
      of: find.byKey(const Key('androidPermissionsTab')),
      matching: find.byType(Scrollable),
    );
    final exactAlarmStatus = find.byKey(
      const Key('exactAlarmPermissionStatus'),
    );
    await tester.scrollUntilVisible(
      exactAlarmStatus,
      250,
      scrollable: permissionList,
    );
    expect(find.text('Alarms and reminders'), findsOneWidget);
    expect(find.textContaining('cannot be revoked'), findsOneWidget);
    expect(tester.widget<Text>(exactAlarmStatus).data, 'Always allowed');
    expect(find.byKey(const Key('manageExactAlarmPermission')), findsNothing);

    expect(gateway.openNotificationSettingsCount, 1);
    expect(gateway.openOverlaySettingsCount, 1);
  });

  testWidgets('mobile settings without a permission model show General only', (
    tester,
  ) async {
    final database = AppDatabase.namedConstructorForTestingOnly(
      NativeDatabase.memory(),
    );
    final permissions = AndroidPermissionController(
      database: database,
      gateway: FakeAndroidPermissionGateway(supported: false),
    );
    final desktopPermissions = DesktopNotificationPermissionController(
      gateway: FakeDesktopNotificationPermissionGateway(supported: false),
    );
    final notificationSettings = await _createNotificationSettings();
    addTearDown(() async {
      permissions.dispose();
      desktopPermissions.dispose();
      notificationSettings.dispose();
      await database.close();
    });

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => SettingsProvider()),
          ChangeNotifierProvider.value(value: permissions),
          ChangeNotifierProvider.value(value: desktopPermissions),
          ChangeNotifierProvider.value(value: notificationSettings),
        ],
        child: MaterialApp(home: SettingsScreen(database: database)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Permissions'), findsNothing);
    expect(find.text('App Settings'), findsOneWidget);
  });

  testWidgets(
    'Linux settings report system-managed notification availability',
    (tester) async {
      final database = AppDatabase.namedConstructorForTestingOnly(
        NativeDatabase.memory(),
      );
      final androidPermissions = AndroidPermissionController(
        database: database,
        gateway: FakeAndroidPermissionGateway(supported: false),
      );
      final desktopPermissions = DesktopNotificationPermissionController(
        gateway: FakeDesktopNotificationPermissionGateway(),
      );
      final settingsStore = FakeDesktopNotificationSettingsStore();
      final notificationSettings = await _createNotificationSettings(
        store: settingsStore,
      );
      addTearDown(() async {
        androidPermissions.dispose();
        desktopPermissions.dispose();
        notificationSettings.dispose();
        await database.close();
      });
      await desktopPermissions.initialize();

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => SettingsProvider()),
            ChangeNotifierProvider.value(value: androidPermissions),
            ChangeNotifierProvider.value(value: desktopPermissions),
            ChangeNotifierProvider.value(value: notificationSettings),
          ],
          child: MaterialApp(home: SettingsScreen(database: database)),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Permissions'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Linux has no app-level'), findsOneWidget);
      expect(
        tester
            .widget<Text>(
              find.byKey(const Key('desktopNotificationPermissionStatus')),
            )
            .data,
        'Available',
      );
      expect(
        find.byKey(const Key('requestDesktopNotificationPermission')),
        findsNothing,
      );

      await tester.tap(find.text('Notifications'));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('desktopNotificationsTab')), findsOneWidget);
      expect(find.text('Step changes'), findsOneWidget);
      expect(find.text('Cyclock completion'), findsNothing);
      expect(
        find.byKey(const Key('desktopCyclockCompletionNotifications')),
        findsNothing,
      );
      expect(find.byIcon(Icons.task_alt), findsOneWidget);
      expect(find.byIcon(Icons.format_list_numbered), findsNothing);
      await tester.tap(find.byKey(const Key('desktopStepChangeNotifications')));
      await tester.pumpAndSettle();
      expect(notificationSettings.stepChangesEnabled, isFalse);
      expect(settingsStore.stepChangeWriteCount, 1);
    },
  );

  testWidgets('macOS settings explain and request visual notifications', (
    tester,
  ) async {
    final database = AppDatabase.namedConstructorForTestingOnly(
      NativeDatabase.memory(),
    );
    final androidPermissions = AndroidPermissionController(
      database: database,
      gateway: FakeAndroidPermissionGateway(supported: false),
    );
    final gateway = FakeDesktopNotificationPermissionGateway(
      snapshot: const DesktopNotificationPermissionSnapshot(
        platformName: 'macOS',
        notificationsAllowed: false,
        canRequestPermission: true,
        systemManaged: false,
      ),
      snapshotAfterRequest: const DesktopNotificationPermissionSnapshot(
        platformName: 'macOS',
        notificationsAllowed: true,
        canRequestPermission: true,
        systemManaged: false,
      ),
    );
    final desktopPermissions = DesktopNotificationPermissionController(
      gateway: gateway,
    );
    final notificationSettings = await _createNotificationSettings();
    addTearDown(() async {
      androidPermissions.dispose();
      desktopPermissions.dispose();
      notificationSettings.dispose();
      await database.close();
    });
    await desktopPermissions.initialize();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => SettingsProvider()),
          ChangeNotifierProvider.value(value: androidPermissions),
          ChangeNotifierProvider.value(value: desktopPermissions),
          ChangeNotifierProvider.value(value: notificationSettings),
        ],
        child: MaterialApp(home: SettingsScreen(database: database)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Permissions'), findsOneWidget);
    await tester.tap(find.text('Permissions'));
    await tester.pumpAndSettle();

    expect(gateway.loadCount, 2);
    expect(find.byKey(const Key('desktopPermissionsTab')), findsOneWidget);
    expect(find.text('Visual notifications'), findsOneWidget);
    expect(
      find.textContaining('Cyclock name, current step name'),
      findsOneWidget,
    );
    expect(find.textContaining('1 out of 6'), findsOneWidget);
    expect(find.textContaining('macOS requires notification'), findsOneWidget);
    expect(
      tester
          .widget<Text>(
            find.byKey(const Key('desktopNotificationPermissionStatus')),
          )
          .data,
      'Not granted',
    );

    await tester.tap(
      find.byKey(const Key('requestDesktopNotificationPermission')),
    );
    await tester.pumpAndSettle();

    expect(gateway.requestCount, 1);
    expect(gateway.loadCount, 3);
    expect(
      tester
          .widget<Text>(
            find.byKey(const Key('desktopNotificationPermissionStatus')),
          )
          .data,
      'Granted',
    );
  });
}

Future<DesktopNotificationSettingsController> _createNotificationSettings({
  FakeDesktopNotificationSettingsStore? store,
}) async {
  final controller = DesktopNotificationSettingsController(
    store: store ?? FakeDesktopNotificationSettingsStore(),
    configurator: FakeDesktopNotificationTypeConfigurator(),
  );
  await controller.initialize();
  return controller;
}
