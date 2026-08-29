import 'package:cyclocks/l10n/generated/app_localizations.dart';
import 'package:flutter/widgets.dart';

export 'package:cyclocks/l10n/generated/app_localizations.dart';

AppLocalizations get englishLocalizations =>
    lookupAppLocalizations(const Locale('en'));

extension AppLocalizationsContext on BuildContext {
  AppLocalizations get l10n =>
      AppLocalizations.of(this) ?? englishLocalizations;
}
