import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/services/app_logger.dart';
import '../../../core/services/update_check_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/diamond_aevum_logo.dart';
import '../../../l10n/app_localizations.dart';
import 'settings_page.dart';

/// Updates, only where the app is not installed from a store.
List<Widget> updatesSection(SettingsPage page) {
  final BuildContext context = page.context;
  final AppLocalizations l10n = page.l10n;
  final ColorScheme scheme = page.scheme;
  final AppSettingsController settings = page.settings;

  if (!settings.showStandaloneAndroidUpdates) return const <Widget>[];
  return page.section(
    title: l10n.settingsUpdatesSection,
    rows: <SettingsRow>[
      (
        keywords: <String?>[
          l10n.settingsUpdatesRow,
          l10n.settingsUpdatesRowSub,
          l10n.appVersionTag,
        ],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.download,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.settingsUpdatesRow,
          subtitle: l10n.settingsUpdatesRowSub,
          trailingText: l10n.appVersionTag,
          onTap: () => _showUpdatesSheet(context, settings),
          showDivider: div,
        ),
      ),
    ],
  );
}

Future<void> _showUpdatesSheet(
  BuildContext context,
  AppSettingsController settings,
) async {
  final AppLocalizations l10n = AppLocalizations.of(context);
  bool checking = false;
  bool checked = false;
  bool checkFailed = false;
  RemoteVersionInfo? availableUpdate;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (BuildContext sheetCtx) {
      final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
      final TextTheme textTheme = Theme.of(sheetCtx).textTheme;

      return StatefulBuilder(
        builder: (BuildContext ctx, StateSetter setLocal) {
          final String statusText;
          final Color statusColor;
          if (availableUpdate != null) {
            statusText = l10n.settingsUpdatesFound(
              availableUpdate!.version,
              availableUpdate!.buildNumber,
            );
            statusColor = AppTheme.paydayAmber;
          } else if (checkFailed) {
            statusText = l10n.settingsUpdatesCheckError;
            statusColor = AppTheme.expenseColor(scheme.brightness);
          } else if (checked) {
            statusText = l10n.settingsUpdatesUpToDate;
            statusColor = AppTheme.incomeColor(scheme.brightness);
          } else {
            statusText = l10n.settingsUpdatesChannel;
            statusColor = scheme.onSurfaceVariant;
          }

          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  EditorialEyebrow(l10n.settingsUpdatesSection),
                  const SizedBox(height: 4),
                  Text(
                    l10n.settingsUpdatesRow,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppleGroupedCard(
                    tintSoft: true,
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: <Widget>[
                        const DiamondAevumLogo(size: 44, showSurfaceTile: true),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                '${l10n.appName} ${l10n.appVersionTag}',
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                statusText,
                                style: textTheme.bodySmall?.copyWith(
                                  color: statusColor,
                                  fontWeight:
                                      (checked ||
                                          availableUpdate != null ||
                                          checkFailed)
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  AppleGroupedCard(
                    padding: EdgeInsets.zero,
                    child: AppleListRow(
                      icon: PixiiIcons.download,
                      iconColor: scheme.onSurface,
                      useMonochromeIcon: true,
                      title: l10n.settingsUpdatesAutoCheck,
                      subtitle: l10n.settingsUpdatesAutoCheckSub,
                      trailing: Switch.adaptive(
                        value: settings.autoCheckUpdates,
                        onChanged: (bool v) async {
                          HapticFeedback.selectionClick();
                          await settings.setAutoCheckUpdates(v);
                          setLocal(() {});
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  FilledButton(
                    onPressed: checking
                        ? null
                        : availableUpdate != null
                        ? () {
                            Navigator.of(sheetCtx).pop();
                            UpdateCheckService.showUpdatePrompt(
                              context,
                              settings,
                              remoteInfo: availableUpdate,
                            );
                          }
                        : () async {
                            HapticFeedback.selectionClick();
                            setLocal(() {
                              checking = true;
                              checkFailed = false;
                              availableUpdate = null;
                            });
                            final RemoteVersionInfo? remote =
                                await UpdateCheckService.fetchRemoteVersion();
                            if (!ctx.mounted) return;
                            if (remote == null) {
                              setLocal(() {
                                checking = false;
                                checkFailed = true;
                              });
                              return;
                            }
                            final bool newer = UpdateCheckService.isRemoteNewer(
                              remoteVersion: remote.version,
                              remoteBuild: remote.buildNumber,
                            );
                            AppLogger.instance.info(
                              'UPDATES',
                              'Manual check: local=${UpdateCheckService.kCurrentVersion}+${UpdateCheckService.kCurrentBuildNumber}, remote=${remote.version}+${remote.buildNumber} -> newer=$newer',
                            );
                            setLocal(() {
                              checking = false;
                              checked = true;
                              availableUpdate = newer ? remote : null;
                            });
                          },
                    child: checking
                        ? SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: scheme.onPrimary,
                            ),
                          )
                        : Text(
                            availableUpdate != null
                                ? l10n.updateStandaloneDownloadAction
                                : l10n.settingsUpdatesCheckNow,
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
