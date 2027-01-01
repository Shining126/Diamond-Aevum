import 'package:material_ui/material_ui.dart';

import '../../../core/config/app_distribution.dart';
import '../../../core/icons/pixii_icons.dart';
import '../../../core/services/native_calendar_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';
import '../widgets/calendar_sync_sheet.dart';
import 'settings_page.dart';

/// The calendars of the phone and, hidden until it works, the personal server.
List<Widget> dataSyncSection(SettingsPage page) {
  final BuildContext context = page.context;
  final AppLocalizations l10n = page.l10n;
  final ColorScheme scheme = page.scheme;
  final AppSettingsController settings = page.settings;

  return page.section(
    title: l10n.settingsSectionDataSync,
    rows: <SettingsRow>[
      if (DevFlags.personalServer)
        (
          keywords: <String?>[
            l10n.settingsProServerRow,
            l10n.settingsProServerRowSub,
            l10n.settingsCalendarSyncBadge,
          ],
          builder: (bool div) => AppleListRow(
            icon: PixiiIcons.server,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.settingsProServerRow,
            subtitle: l10n.settingsProServerRowSub,
            trailingText: l10n.settingsCalendarSyncBadge,
            onTap: () => _showServerSheet(context, settings),
            showDivider: div,
          ),
        ),
      (
        keywords: <String?>[
          l10n.settingsCalendarSyncRow,
          l10n.settingsCalendarSyncRowSub,
          l10n.settingsSectionCalendar,
          'iCloud',
          'Google',
          'Outlook',
          'CalDAV',
        ],
        builder: (bool div) => AnimatedBuilder(
          animation: DeviceCalendarStore.instance,
          builder: (BuildContext _, Widget? _) {
            final DeviceCalendarStore calStore = DeviceCalendarStore.instance;
            final bool synced =
                calStore.hasPermission && settings.calendarSyncEnabled;
            return AppleListRow(
              icon: PixiiIcons.calendar,
              iconColor: scheme.onSurface,
              useMonochromeIcon: true,
              title: l10n.settingsCalendarSyncRow,
              subtitle: l10n.settingsCalendarSyncRowSub,
              trailingText: synced
                  ? l10n.settingsNotificationsOn
                  : l10n.settingsNotificationsOff,
              onTap: () =>
                  showCalendarSyncSheet(context: context, settings: settings),
              showDivider: div,
            );
          },
        ),
      ),
    ],
  );
}

Future<void> _showServerSheet(
  BuildContext context,
  AppSettingsController settings,
) async {
  final AppLocalizations l10n = AppLocalizations.of(context);

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (BuildContext sheetCtx) {
      final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
      final TextTheme textTheme = Theme.of(sheetCtx).textTheme;

      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          EditorialEyebrow(l10n.settingsSectionDataSync),
                          const SizedBox(height: 4),
                          Text(
                            l10n.settingsProServerRow,
                            style: textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.paydayAmber.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        l10n.settingsCalendarSyncBadge,
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.paydayAmber,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.settingsProServerSubtitle,
                  style: textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 18),
                AppleGroupedCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        l10n.settingsProServerUrlLabel,
                        style: textTheme.labelMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        enabled: false,
                        decoration: InputDecoration(
                          hintText: 'https://sync.example.org',
                          prefixIcon: Icon(PixiiIcons.server, size: 18),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        l10n.settingsProServerTokenLabel,
                        style: textTheme.labelMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        enabled: false,
                        decoration: InputDecoration(
                          hintText: '••••••••••••••••',
                          prefixIcon: Icon(PixiiIcons.user, size: 18),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                AppleGroupedCard(
                  tintSoft: true,
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: <Widget>[
                      Icon(
                        PixiiIcons.info,
                        size: 17,
                        color: scheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          l10n.settingsProUnavailableNotice,
                          style: TextStyle(
                            fontSize: 13,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
