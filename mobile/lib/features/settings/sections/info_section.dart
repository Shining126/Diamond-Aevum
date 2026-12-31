import '../../../core/config/app_version.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/diamond_aevum_logo.dart';
import '../../../l10n/app_localizations.dart';
import '../help_screen.dart';
import '../legal_screen.dart';
import 'settings_page.dart';

/// Version, help, author and licences. A long press on the icon turns the debug
/// tools on and off.
List<Widget> infoSection(SettingsPage page) {
  final BuildContext context = page.context;
  final AppLocalizations l10n = page.l10n;
  final ColorScheme scheme = page.scheme;
  final TextTheme textTheme = page.textTheme;
  final AppSettingsController settings = page.settings;

  if (!page.matches(<String?>[
    l10n.settingsSectionInfo,
    l10n.appName,
    AppVersion.full,
    l10n.feedbackRowTitle,
    l10n.feedbackRowSub,
    'Feedback',
    'Bug',
    l10n.settingsAuthorRow,
    'Shining126 - Luis Stefano Pislaru',
    l10n.settingsLicenseRow,
    'Apache 2.0',
    l10n.helpRowTitle,
    l10n.helpRowSub,
    l10n.legalRowTitle,
    l10n.legalRowSub,
    l10n.licensesRowTitle,
    l10n.licensesRowSub,
  ])) {
    return const <Widget>[];
  }
  return <Widget>[
    AppleSectionHeader(title: l10n.settingsSectionInfo),
    AppleGroupedCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: <Widget>[
                GestureDetector(
                  onLongPress: () async {
                    HapticFeedback.heavyImpact();
                    final bool next = !settings.debugMode;
                    await settings.setDebugMode(next);
                    if (context.mounted) {
                      showAppToast(
                        context,
                        next
                            ? l10n.settingsDebugEnabledToast
                            : l10n.settingsDebugDisabledToast,
                        icon: PixiiIcons.info,
                      );
                    }
                  },
                  child: const DiamondAevumLogo(
                    size: 46,
                    showSurfaceTile: true,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      HighlightedText(
                        l10n.appName,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      HighlightedText(
                        AppVersion.full,
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 56),
            child: Divider(
              height: 0.8,
              thickness: 0.8,
              color: scheme.outlineVariant,
            ),
          ),
          AppleListRow(
            icon: PixiiIcons.help,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.helpRowTitle,
            subtitle: l10n.helpRowSub,
            onTap: () => Navigator.of(
              context,
              rootNavigator: true,
            ).push(MaterialPageRoute<void>(builder: (_) => const HelpScreen())),
            showDivider: true,
          ),
          AppleListRow(
            icon: PixiiIcons.mail,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.feedbackRowTitle,
            subtitle: l10n.feedbackRowSub,
            trailingText: l10n.settingsCalendarSyncBadge,
            onTap: () => showAppToast(context, l10n.feedbackSoonToast),
            showDivider: true,
          ),
          AppleListRow(
            icon: PixiiIcons.author,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.settingsAuthorRow,
            subtitle: 'Shining126 - Luis Stefano Pislaru',
            showDivider: true,
          ),
          AppleListRow(
            icon: PixiiIcons.license,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.settingsLicenseRow,
            subtitle: 'Apache 2.0',
            showDivider: true,
          ),
          AppleListRow(
            icon: PixiiIcons.lockShield,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.legalRowTitle,
            subtitle: l10n.legalRowSub,
            onTap: () => Navigator.of(context, rootNavigator: true).push(
              MaterialPageRoute<void>(builder: (_) => const LegalScreen()),
            ),
            showDivider: true,
          ),
          AppleListRow(
            icon: PixiiIcons.license,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.licensesRowTitle,
            subtitle: l10n.licensesRowSub,
            onTap: () => Navigator.of(context, rootNavigator: true).push(
              MaterialPageRoute<void>(
                builder: (BuildContext pageCtx) {
                  final ThemeData theme = Theme.of(pageCtx);
                  // An opaque app bar keeps status bar icons readable.
                  return Theme(
                    data: theme.copyWith(
                      appBarTheme: theme.appBarTheme.copyWith(
                        backgroundColor: theme.scaffoldBackgroundColor,
                      ),
                    ),
                    child: LicensePage(
                      applicationName: l10n.appName,
                      applicationVersion: AppVersion.full,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    ),
  ];
}
