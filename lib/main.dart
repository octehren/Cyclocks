import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/presentation/screens/cyclocks_index_screen.dart';
import 'package:cyclocks/helpers/theme.dart';
import 'package:cyclocks/helpers/database_helper.dart';
import 'package:cyclocks/helpers/cyclock_notification_service.dart';
import 'package:cyclocks/helpers/cyclock_navigation.dart';
import 'package:cyclocks/l10n/l10n.dart';
import 'package:cyclocks/presentation/widgets/cyclock_app_chrome.dart';
import 'package:cyclocks/providers/cyclock_session_controller.dart';
import 'package:cyclocks/providers/android_permission_controller.dart';
import 'package:cyclocks/providers/desktop_notification_permission_controller.dart';
import 'package:cyclocks/providers/desktop_notification_settings_controller.dart';
import 'package:cyclocks/providers/settings_provider.dart';
import 'package:timezone/data/latest_all.dart' as tz;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final database = AppDatabase();
  final settingsProvider = SettingsProvider(database: database);
  await settingsProvider.initialize();

  // 1. Initialize Timezone Database
  tz.initializeTimeZones();

  cyclockNotificationService.configureLocale(settingsProvider.locale);
  await cyclockNotificationService.initialize();

  await DatabaseHelper.initializeDefaultCyclocks(
    database,
    localizations: lookupAppLocalizations(settingsProvider.locale),
  );

  final androidPermissionController = AndroidPermissionController(
    database: database,
  );
  await androidPermissionController.initialize();
  final desktopNotificationPermissionController =
      DesktopNotificationPermissionController();
  await desktopNotificationPermissionController.initialize();
  final desktopNotificationSettingsController =
      DesktopNotificationSettingsController();
  await desktopNotificationSettingsController.initialize();

  runApp(
    MyApp(
      database: database,
      androidPermissionController: androidPermissionController,
      desktopNotificationPermissionController:
          desktopNotificationPermissionController,
      desktopNotificationSettingsController:
          desktopNotificationSettingsController,
      settingsProvider: settingsProvider,
    ),
  );
}

class MyApp extends StatelessWidget {
  final AppDatabase database;
  final CyclockSessionController? sessionController;
  final AndroidPermissionController? androidPermissionController;
  final DesktopNotificationPermissionController?
  desktopNotificationPermissionController;
  final DesktopNotificationSettingsController?
  desktopNotificationSettingsController;
  final SettingsProvider? settingsProvider;

  const MyApp({
    super.key,
    required this.database,
    this.sessionController,
    this.androidPermissionController,
    this.desktopNotificationPermissionController,
    this.desktopNotificationSettingsController,
    this.settingsProvider,
  });

  @override
  Widget build(BuildContext context) {
    final sessionProvider = sessionController == null
        ? ChangeNotifierProvider<CyclockSessionController>(
            create: (_) => CyclockSessionController(database: database),
          )
        : ChangeNotifierProvider<CyclockSessionController>.value(
            value: sessionController!,
          );

    final permissionProvider = androidPermissionController == null
        ? ChangeNotifierProvider<AndroidPermissionController>(
            create: (_) =>
                AndroidPermissionController(database: database)..initialize(),
          )
        : ChangeNotifierProvider<AndroidPermissionController>.value(
            value: androidPermissionController!,
          );

    final desktopPermissionProvider =
        desktopNotificationPermissionController == null
        ? ChangeNotifierProvider<DesktopNotificationPermissionController>(
            create: (_) =>
                DesktopNotificationPermissionController()..initialize(),
          )
        : ChangeNotifierProvider<DesktopNotificationPermissionController>.value(
            value: desktopNotificationPermissionController!,
          );

    final desktopNotificationSettingsProvider =
        desktopNotificationSettingsController == null
        ? ChangeNotifierProvider<DesktopNotificationSettingsController>(
            create: (_) =>
                DesktopNotificationSettingsController()..initialize(),
          )
        : ChangeNotifierProvider<DesktopNotificationSettingsController>.value(
            value: desktopNotificationSettingsController!,
          );

    return MultiProvider(
      providers: [
        if (settingsProvider == null)
          ChangeNotifierProvider(
            create: (_) => SettingsProvider(database: database)..initialize(),
          )
        else
          ChangeNotifierProvider<SettingsProvider>.value(
            value: settingsProvider!,
          ),
        sessionProvider,
        permissionProvider,
        desktopPermissionProvider,
        desktopNotificationSettingsProvider,
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, child) {
          cyclockNotificationService.configureLocale(settings.locale);
          return MaterialApp(
            navigatorKey: cyclockNavigatorKey,
            navigatorObservers: [cyclockRouteObserver],
            title: englishLocalizations.appTitle,
            onGenerateTitle: (context) => context.l10n.appTitle,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: settings.locale,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: settings.themeMode,
            home: CyclocksIndexScreen(database: database),
            builder: (context, child) => CyclockAppChrome(
              database: database,
              child: child ?? const SizedBox.shrink(),
            ),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
