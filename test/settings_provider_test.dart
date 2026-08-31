import 'package:cyclocks/data/database.dart';
import 'package:cyclocks/providers/settings_provider.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase database;

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    database = AppDatabase.namedConstructorForTestingOnly(
      NativeDatabase.memory(),
    );
  });

  tearDown(() async {
    await database.close();
  });

  test(
    'uses the first supported device language while preferences are unset',
    () async {
      final settings = SettingsProvider(
        database: database,
        deviceLocales: const [Locale('it'), Locale('hu', 'HU')],
      );
      addTearDown(settings.dispose);

      await settings.initialize();

      expect(settings.language, 'hu');
      expect(settings.locale, const Locale('hu'));
      expect(settings.followsDeviceLanguage, isTrue);
      expect(settings.themeMode, ThemeMode.system);
      expect(settings.followsDeviceTheme, isTrue);
    },
  );

  test('resolves Brazilian Portuguese and Latin American Spanish', () async {
    final brazilianSettings = SettingsProvider(
      database: database,
      deviceLocales: const [Locale('pt', 'BR')],
    );
    addTearDown(brazilianSettings.dispose);
    await brazilianSettings.initialize();

    expect(brazilianSettings.language, 'pt_BR');
    expect(brazilianSettings.locale, const Locale('pt', 'BR'));

    final latinAmericanSettings = SettingsProvider(
      database: database,
      deviceLocales: const [Locale('es', 'MX')],
    );
    addTearDown(latinAmericanSettings.dispose);
    await latinAmericanSettings.initialize();

    expect(latinAmericanSettings.language, 'es_419');
    expect(latinAmericanSettings.locale, const Locale('es', '419'));
  });

  test(
    'falls back to English when no supported device language exists',
    () async {
      final settings = SettingsProvider(
        database: database,
        deviceLocales: const [Locale('it'), Locale('ja')],
      );
      addTearDown(settings.dispose);

      await settings.initialize();

      expect(settings.language, 'en');
    },
  );

  test('persists explicit language and theme preferences in Drift', () async {
    final settings = SettingsProvider(
      database: database,
      deviceLocales: const [Locale('es')],
    );
    addTearDown(settings.dispose);
    await settings.initialize();

    await settings.setLanguage('pt_BR');
    await settings.toggleDarkMode(false);

    expect(await database.appSettingsDao.getLanguagePreference(), 'pt_BR');
    expect(await database.appSettingsDao.getDarkModePreference(), isFalse);
    expect(settings.language, 'pt_BR');
    expect(settings.locale, const Locale('pt', 'BR'));
    expect(settings.themeMode, ThemeMode.light);
    expect(settings.followsDeviceLanguage, isFalse);
    expect(settings.followsDeviceTheme, isFalse);
  });

  test('migrates existing SharedPreferences values into Drift once', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'isDarkMode': true,
      'language': 'fr',
    });
    final settings = SettingsProvider(
      database: database,
      deviceLocales: const [Locale('es')],
    );
    addTearDown(settings.dispose);

    await settings.initialize();

    expect(settings.themeMode, ThemeMode.dark);
    expect(settings.language, 'fr');
    expect(await database.appSettingsDao.getDarkModePreference(), isTrue);
    expect(await database.appSettingsDao.getLanguagePreference(), 'fr');
  });

  test('reacts to device locale changes until a language is chosen', () async {
    final settings = SettingsProvider(
      database: database,
      deviceLocales: const [Locale('es')],
    );
    addTearDown(settings.dispose);
    await settings.initialize();

    settings.didChangeLocales(const [Locale('de')]);
    expect(settings.language, 'de');

    await settings.setLanguage('pt');
    settings.didChangeLocales(const [Locale('hu')]);
    expect(settings.language, 'pt');
  });

  testWidgets('system theme follows device brightness with a light fallback', (
    tester,
  ) async {
    tester.binding.platformDispatcher.platformBrightnessTestValue =
        Brightness.dark;
    addTearDown(
      tester.binding.platformDispatcher.clearPlatformBrightnessTestValue,
    );
    final settings = SettingsProvider(
      database: database,
      deviceLocales: const [Locale('en')],
    );
    addTearDown(settings.dispose);
    await settings.initialize();

    await tester.pumpWidget(
      AnimatedBuilder(
        animation: settings,
        builder: (context, _) => MaterialApp(
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: settings.themeMode,
          home: Builder(
            builder: (context) => Text(
              Theme.of(context).brightness.name,
              textDirection: TextDirection.ltr,
            ),
          ),
        ),
      ),
    );
    expect(find.text('dark'), findsOneWidget);

    tester.binding.platformDispatcher.platformBrightnessTestValue =
        Brightness.light;
    await tester.pumpAndSettle();
    expect(find.text('light'), findsOneWidget);
  });
}
