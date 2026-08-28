import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/helpers/android_permission_gateway.dart';
import 'package:cyclocks/presentation/screens/settings_screen.dart';
import 'package:cyclocks/providers/android_permission_controller.dart';
import 'package:cyclocks/providers/settings_provider.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_android_permission_gateway.dart';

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
    addTearDown(() async {
      permissions.dispose();
      await database.close();
    });
    await permissions.initialize();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => SettingsProvider()),
          ChangeNotifierProvider.value(value: permissions),
        ],
        child: MaterialApp(home: SettingsScreen(database: database)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('General'), findsOneWidget);
    expect(find.text('Permissions'), findsOneWidget);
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

  testWidgets('non-Android settings do not show a Permissions tab', (
    tester,
  ) async {
    final database = AppDatabase.namedConstructorForTestingOnly(
      NativeDatabase.memory(),
    );
    final permissions = AndroidPermissionController(
      database: database,
      gateway: FakeAndroidPermissionGateway(supported: false),
    );
    addTearDown(() async {
      permissions.dispose();
      await database.close();
    });

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => SettingsProvider()),
          ChangeNotifierProvider.value(value: permissions),
        ],
        child: MaterialApp(home: SettingsScreen(database: database)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Permissions'), findsNothing);
    expect(find.text('App Settings'), findsOneWidget);
  });
}
