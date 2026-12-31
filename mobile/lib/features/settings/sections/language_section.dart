import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/app_languages.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/widgets/language_picker.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';
import 'settings_page.dart';

/// Language of the app.
List<Widget> languageSection(SettingsPage page) {
  final BuildContext context = page.context;
  final AppLocalizations l10n = page.l10n;
  final ColorScheme scheme = page.scheme;
  final AppSettingsController settings = page.settings;

  final String language =
      kAppLanguages[settings.localeCode] ?? l10n.settingsLanguageSystem;
  return page.section(
    title: l10n.settingsSectionLanguage,
    rows: <SettingsRow>[
      (
        keywords: <String?>[
          l10n.settingsLanguageRow,
          language,
          ...kAppLanguages.values,
        ],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.globe,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.settingsLanguageRow,
          trailingText: language,
          onTap: () => showLanguagePicker(context: context, settings: settings),
          showDivider: div,
        ),
      ),
    ],
  );
}
