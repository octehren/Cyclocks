import 'dart:io';

import 'package:cyclocks/l10n/l10n.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('all supported languages load translated application strings', () async {
    const expectedCodes = {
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
    expect(
      AppLocalizations.supportedLocales.map((locale) => locale.toString()),
      expectedCodes,
    );

    for (final locale in AppLocalizations.supportedLocales) {
      final localizations = await AppLocalizations.delegate.load(locale);
      expect(localizations.settings, isNotEmpty);
      expect(localizations.backupDisclaimer, contains('C0'));
      expect(localizations.createCyclock, isNotEmpty);
      expect(localizations.cameraError('camera'), contains('camera'));
      if (locale.languageCode != 'en') {
        expect(localizations.dataManagement, isNot('Data Management'));
        expect(localizations.darkMode, isNot('Dark Mode'));
      }
    }
  });

  test('Apple bundles advertise the regional language options', () {
    for (final path in const [
      'ios/Runner/Info.plist',
      'macos/Runner/Info.plist',
    ]) {
      final infoPlist = File(path).readAsStringSync();
      expect(infoPlist, contains('<string>es-419</string>'));
      expect(infoPlist, contains('<string>pt-BR</string>'));
    }
  });
}
