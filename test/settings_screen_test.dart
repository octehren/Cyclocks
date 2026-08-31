import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/helpers/android_permission_gateway.dart';
import 'package:cyclocks/helpers/cyclocks_backup_file_gateway.dart';
import 'package:cyclocks/helpers/cyclocks_backup_service.dart';
import 'package:cyclocks/helpers/cyclocks_qr_platform.dart';
import 'package:cyclocks/helpers/desktop_notification_permission_gateway.dart';
import 'package:cyclocks/l10n/l10n.dart';
import 'package:cyclocks/presentation/screens/settings_screen.dart';
import 'package:cyclocks/providers/android_permission_controller.dart';
import 'package:cyclocks/providers/desktop_notification_permission_controller.dart';
import 'package:cyclocks/providers/desktop_notification_settings_controller.dart';
import 'package:cyclocks/providers/settings_provider.dart';
import 'package:drift/drift.dart';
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
          ChangeNotifierProvider(
            create: (_) => SettingsProvider(database: database),
          ),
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
          ChangeNotifierProvider(
            create: (_) => SettingsProvider(database: database),
          ),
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
    await tester.scrollUntilVisible(
      find.byKey(const Key('exportCyclocksData')),
      250,
    );
    expect(find.byKey(const Key('exportCyclocksData')), findsOneWidget);
    expect(find.byKey(const Key('importCyclocksData')), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('scanCyclocksQr')), findsOneWidget);
    expect(find.byKey(const Key('showCyclocksQr')), findsNothing);
    expect(find.text(cyclocksBackupDisclaimer), findsOneWidget);
    final dataTitleTop = tester.getTopLeft(find.text('Data Management')).dy;
    final disclaimerTop = tester
        .getTopLeft(find.byKey(const Key('cyclocksBackupDisclaimer')))
        .dy;
    final exportTop = tester
        .getTopLeft(find.byKey(const Key('exportCyclocksData')))
        .dy;
    expect(dataTitleTop, lessThan(disclaimerTop));
    expect(disclaimerTop, lessThan(exportTop));
  });

  testWidgets('Data Management exposes only the assigned QR platform role', (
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

    Widget app(CyclocksQrRole role) => MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => SettingsProvider(database: database),
        ),
        ChangeNotifierProvider.value(value: permissions),
        ChangeNotifierProvider.value(value: desktopPermissions),
        ChangeNotifierProvider.value(value: notificationSettings),
      ],
      child: MaterialApp(
        home: SettingsScreen(database: database, qrRole: role),
      ),
    );

    await tester.pumpWidget(app(CyclocksQrRole.scan));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byKey(const Key('scanCyclocksQr')),
      250,
    );
    expect(find.byKey(const Key('scanCyclocksQr')), findsOneWidget);
    expect(find.byKey(const Key('showCyclocksQr')), findsNothing);
    expect(find.text('Scan Cyclocks QR code'), findsOneWidget);

    await tester.pumpWidget(app(CyclocksQrRole.unavailable));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('scanCyclocksQr')), findsNothing);
    expect(find.byKey(const Key('showCyclocksQr')), findsNothing);
    expect(find.text(cyclocksBackupDisclaimer), findsOneWidget);
  });

  testWidgets('language selector applies and persists every app locale', (
    tester,
  ) async {
    final database = AppDatabase.namedConstructorForTestingOnly(
      NativeDatabase.memory(),
    );
    final settings = SettingsProvider(
      database: database,
      deviceLocales: const [Locale('en')],
    );
    final permissions = AndroidPermissionController(
      database: database,
      gateway: FakeAndroidPermissionGateway(supported: false),
    );
    final desktopPermissions = DesktopNotificationPermissionController(
      gateway: FakeDesktopNotificationPermissionGateway(supported: false),
    );
    final notificationSettings = await _createNotificationSettings();
    await settings.initialize();
    addTearDown(() async {
      settings.dispose();
      permissions.dispose();
      desktopPermissions.dispose();
      notificationSettings.dispose();
      await database.close();
    });

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: settings),
          ChangeNotifierProvider.value(value: permissions),
          ChangeNotifierProvider.value(value: desktopPermissions),
          ChangeNotifierProvider.value(value: notificationSettings),
        ],
        child: Consumer<SettingsProvider>(
          builder: (context, currentSettings, _) => MaterialApp(
            locale: currentSettings.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: SettingsScreen(database: database),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Language'));
    await tester.pumpAndSettle();
    for (final entry in SettingsProvider.nativeLanguageNames.entries) {
      final tile = tester.widget<ListTile>(
        find.byKey(Key('languageOption_${entry.key}')),
      );
      expect((tile.title! as Text).data, entry.value);
    }

    await tester.tap(find.byKey(const Key('languageOption_hu')));
    await tester.pumpAndSettle();

    expect(find.text('Beállítások'), findsOneWidget);
    expect(find.text('Alkalmazásbeállítások'), findsOneWidget);
    expect(await database.appSettingsDao.getLanguagePreference(), 'hu');

    await tester.tap(find.text('Nyelv'));
    await tester.pumpAndSettle();
    for (final entry in const <String, String>{
      'en': 'English',
      'pt_BR': 'Português (Brasil)',
      'es_419': 'Español (Latinoamérica)',
    }.entries) {
      final tile = tester.widget<ListTile>(
        find.byKey(Key('languageOption_${entry.key}')),
      );
      expect((tile.title! as Text).data, entry.value);
    }
  });

  testWidgets('General settings export and import Cyclock backup files', (
    tester,
  ) async {
    final database = AppDatabase.namedConstructorForTestingOnly(
      NativeDatabase.memory(),
    );
    final source = AppDatabase.namedConstructorForTestingOnly(
      NativeDatabase.memory(),
    );
    final localId = await database.cyclocksDao.insertCyclock(
      const CyclocksCompanion(
        name: Value('C0'),
        lastEditedAt: Value(100),
        colorPalette: Value('blue'),
        icon: Value('timer'),
      ),
    );
    await source.cyclocksDao.insertCyclock(
      const CyclocksCompanion(
        name: Value('C0'),
        lastEditedAt: Value(200),
        colorPalette: Value('green'),
        icon: Value('study'),
      ),
    );
    final importFile = await CyclocksBackupService(source).createBackup();
    final files = _FakeCyclocksBackupFileGateway(importBytes: importFile.bytes);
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
      await source.close();
    });

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => SettingsProvider(database: database),
          ),
          ChangeNotifierProvider.value(value: permissions),
          ChangeNotifierProvider.value(value: desktopPermissions),
          ChangeNotifierProvider.value(value: notificationSettings),
        ],
        child: MaterialApp(
          home: SettingsScreen(database: database, backupFileGateway: files),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final exportButton = find.byKey(const Key('exportCyclocksData'));
    await tester.scrollUntilVisible(exportButton, 250);
    await tester.tap(exportButton);
    await tester.pumpAndSettle();

    expect(
      files.savedFilename,
      matches(RegExp(r'^backup_\d{8}T\d{9}Z\.cyclocks$')),
    );
    expect(files.savedBytes, isNotEmpty);
    expect(find.textContaining('Exported 1 Cyclocks'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    final importButton = find.byKey(const Key('importCyclocksData'));
    await tester.ensureVisible(importButton);
    await tester.tap(importButton);
    await tester.pumpAndSettle();

    expect(find.textContaining('1 replaced'), findsOneWidget);
    final imported = (await database.cyclocksDao.getAllCyclocks()).single;
    expect(imported.id, localId);
    expect(imported.lastEditedAt, 200);
    expect(imported.colorPalette, 'green');
    expect(imported.icon, 'study');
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
            ChangeNotifierProvider(
              create: (_) => SettingsProvider(database: database),
            ),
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
          ChangeNotifierProvider(
            create: (_) => SettingsProvider(database: database),
          ),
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

class _FakeCyclocksBackupFileGateway implements CyclocksBackupFileGateway {
  _FakeCyclocksBackupFileGateway({required this.importBytes});

  final Uint8List importBytes;
  String? savedFilename;
  Uint8List? savedBytes;

  @override
  Future<Uint8List?> pickBackup({required String dialogTitle}) async =>
      importBytes;

  @override
  Future<bool> saveBackup({
    required String filename,
    required Uint8List bytes,
    required String dialogTitle,
  }) async {
    savedFilename = filename;
    savedBytes = bytes;
    return true;
  }
}
