import 'package:cyclocks/data/database.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider with ChangeNotifier, WidgetsBindingObserver {
  SettingsProvider({
    required AppDatabase database,
    Iterable<Locale>? deviceLocales,
  }) : _database = database,
       _deviceLanguage = resolveDeviceLanguage(
         deviceLocales ?? WidgetsBinding.instance.platformDispatcher.locales,
       ) {
    WidgetsBinding.instance.addObserver(this);
  }

  static const supportedLanguageCodes = <String>{
    'en',
    'es',
    'es_419',
    'pt',
    'pt_BR',
    'fr',
    'de',
    'hu',
    'zh',
  };

  static const nativeLanguageNames = <String, String>{
    'en': 'English',
    'es': 'Español (España)',
    'es_419': 'Español (Latinoamérica)',
    'pt': 'Português (Portugal)',
    'pt_BR': 'Português (Brasil)',
    'fr': 'Français',
    'de': 'Deutsch',
    'hu': 'Magyar',
    'zh': '中文（普通话）',
  };

  static const _localesByLanguage = <String, Locale>{
    'en': Locale('en'),
    'es': Locale('es'),
    'es_419': Locale('es', '419'),
    'pt': Locale('pt'),
    'pt_BR': Locale('pt', 'BR'),
    'fr': Locale('fr'),
    'de': Locale('de'),
    'hu': Locale('hu'),
    'zh': Locale('zh'),
  };

  static const _latinAmericanSpanishRegions = <String>{
    '419',
    'AR',
    'BO',
    'CL',
    'CO',
    'CR',
    'CU',
    'DO',
    'EC',
    'SV',
    'GT',
    'HN',
    'MX',
    'NI',
    'PA',
    'PY',
    'PE',
    'PR',
    'UY',
    'VE',
  };

  final AppDatabase _database;
  bool? _darkModePreference;
  String? _languagePreference;
  String _deviceLanguage;

  bool get isDarkMode =>
      _darkModePreference ??
      WidgetsBinding.instance.platformDispatcher.platformBrightness ==
          Brightness.dark;
  ThemeMode get themeMode => switch (_darkModePreference) {
    true => ThemeMode.dark,
    false => ThemeMode.light,
    null => ThemeMode.system,
  };
  String get language => _languagePreference ?? _deviceLanguage;
  Locale get locale => _localesByLanguage[language] ?? const Locale('en');
  bool get followsDeviceTheme => _darkModePreference == null;
  bool get followsDeviceLanguage => _languagePreference == null;

  Future<void> initialize({SharedPreferences? legacyPreferences}) async {
    _darkModePreference = await _database.appSettingsDao
        .getDarkModePreference();
    _languagePreference = await _database.appSettingsDao
        .getLanguagePreference();
    if (!supportedLanguageCodes.contains(_languagePreference)) {
      _languagePreference = null;
    }

    final preferences =
        legacyPreferences ?? await SharedPreferences.getInstance();
    if (_darkModePreference == null && preferences.containsKey('isDarkMode')) {
      final legacyDarkMode = preferences.getBool('isDarkMode');
      if (legacyDarkMode != null) {
        _darkModePreference = legacyDarkMode;
        await _database.appSettingsDao.setDarkModePreference(legacyDarkMode);
      }
    }
    if (_languagePreference == null && preferences.containsKey('language')) {
      final legacyLanguage = preferences.getString('language');
      if (legacyLanguage != null &&
          supportedLanguageCodes.contains(legacyLanguage)) {
        _languagePreference = legacyLanguage;
        await _database.appSettingsDao.setLanguagePreference(legacyLanguage);
      }
    }
    notifyListeners();
  }

  Future<void> toggleDarkMode(bool value) async {
    final previous = _darkModePreference;
    _darkModePreference = value;
    notifyListeners();
    try {
      await _database.appSettingsDao.setDarkModePreference(value);
    } catch (_) {
      _darkModePreference = previous;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> setLanguage(String languageCode) async {
    if (!supportedLanguageCodes.contains(languageCode)) {
      throw ArgumentError.value(
        languageCode,
        'languageCode',
        'Unsupported language',
      );
    }
    final previous = _languagePreference;
    _languagePreference = languageCode;
    notifyListeners();
    try {
      await _database.appSettingsDao.setLanguagePreference(languageCode);
    } catch (_) {
      _languagePreference = previous;
      notifyListeners();
      rethrow;
    }
  }

  @override
  void didChangeLocales(List<Locale>? locales) {
    if (_languagePreference != null) return;
    final resolved = resolveDeviceLanguage(locales ?? const <Locale>[]);
    if (resolved == _deviceLanguage) return;
    _deviceLanguage = resolved;
    notifyListeners();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  static String resolveDeviceLanguage(Iterable<Locale> locales) {
    for (final locale in locales) {
      final region = locale.countryCode?.toUpperCase();
      if (locale.languageCode == 'pt' && region == 'BR') return 'pt_BR';
      if (locale.languageCode == 'es' &&
          region != null &&
          _latinAmericanSpanishRegions.contains(region)) {
        return 'es_419';
      }
      if (supportedLanguageCodes.contains(locale.languageCode)) {
        return locale.languageCode;
      }
    }
    return 'en';
  }

  static String nativeLanguageName(String languageCode) =>
      nativeLanguageNames[languageCode] ?? nativeLanguageNames['en']!;
}
