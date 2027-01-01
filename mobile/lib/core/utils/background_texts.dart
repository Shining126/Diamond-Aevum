import 'dart:ui';

import '../../l10n/app_localizations.dart';

/// Texts for what is written outside the widget tree, such as notifications and
/// the home screen widget: in the language [chosen] in the app, or the phone's.
AppLocalizations backgroundTexts(Locale? chosen) {
  for (final Locale locale in <Locale>[
    ?chosen,
    ...PlatformDispatcher.instance.locales,
  ]) {
    if (AppLocalizations.delegate.isSupported(locale)) {
      return lookupAppLocalizations(Locale(locale.languageCode));
    }
  }
  return lookupAppLocalizations(AppLocalizations.supportedLocales.first);
}
