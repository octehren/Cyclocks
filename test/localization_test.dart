import 'package:cyclocks/l10n/l10n.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('all supported languages load translated application strings', () async {
    const expectedCodes = {'en', 'es', 'pt', 'fr', 'de', 'hu', 'zh'};
    expect(
      AppLocalizations.supportedLocales.map((locale) => locale.languageCode),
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
}
