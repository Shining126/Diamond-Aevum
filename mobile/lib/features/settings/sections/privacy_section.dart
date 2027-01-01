import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/services/site_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';
import '../legal_screen.dart';
import 'settings_page.dart';

/// How the data is handled, the legal notes and the count of active users.
List<Widget> privacySection(SettingsPage page) {
  final AppLocalizations l10n = page.l10n;
  final ColorScheme scheme = page.scheme;
  final AppSettingsController settings = page.settings;
  final bool counted = settings.usageCounting ?? false;

  void open(Widget screen) => Navigator.of(
    page.context,
    rootNavigator: true,
  ).push(MaterialPageRoute<void>(builder: (_) => screen));

  Future<void> setCounted(bool allowed) async {
    HapticFeedback.selectionClick();
    await settings.setUsageCounting(allowed);
    await SiteService.countUsage(settings);
  }

  return page.section(
    title: l10n.settingsSectionPrivacy,
    rows: <SettingsRow>[
      (
        keywords: <String?>[l10n.privacyRowTitle, l10n.privacyRowSub],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.lockShield,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.privacyRowTitle,
          subtitle: l10n.privacyRowSub,
          onTap: () => open(const PrivacyScreen()),
          showDivider: div,
        ),
      ),
      (
        keywords: <String?>[l10n.usageRowTitle, l10n.usageRowSub],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.user,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.usageRowTitle,
          subtitle: l10n.usageRowSub,
          trailing: Switch.adaptive(value: counted, onChanged: setCounted),
          onTap: () => setCounted(!counted),
          showDivider: div,
        ),
      ),
      (
        keywords: <String?>[l10n.legalNotesRowTitle, l10n.legalNotesRowSub],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.license,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.legalNotesRowTitle,
          subtitle: l10n.legalNotesRowSub,
          onTap: () => open(const LegalScreen()),
          showDivider: div,
        ),
      ),
    ],
  );
}
