import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/config/app_distribution.dart';
import '../../../core/icons/pixii_icons.dart';
import '../../../core/services/app_logger.dart';
import '../../../core/services/update_check_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';
import '../../onboarding/widgets/first_launch_intro.dart';
import '../debug_logs_screen.dart';
import 'settings_page.dart';

/// Tools for testing, shown after a long press on the icon in Info.
List<Widget> debugSection(SettingsPage page) {
  final BuildContext context = page.context;
  final AppLocalizations l10n = page.l10n;
  final ColorScheme scheme = page.scheme;
  final TextTheme textTheme = page.textTheme;
  final AppSettingsController settings = page.settings;
  final FinanceController finance = page.finance;

  final bool isAndroid = defaultTargetPlatform == TargetPlatform.android;
  if (!settings.debugMode) return const <Widget>[];
  return page.section(
    title: l10n.settingsSectionDebug,
    rows: <SettingsRow>[
      (
        keywords: <String?>[l10n.debugLogsTitle, l10n.debugLogsSub],
        builder: (bool div) => AnimatedBuilder(
          animation: AppLogger.instance,
          builder: (BuildContext ctx, Widget? _) {
            return AppleListRow(
              icon: PixiiIcons.license,
              iconColor: scheme.onSurface,
              useMonochromeIcon: true,
              title: l10n.debugLogsTitle,
              subtitle: l10n.debugLogsSub,
              trailingText: '${AppLogger.instance.count}',
              showDivider: div,
              onTap: () {
                Navigator.of(context).push<void>(
                  MaterialPageRoute<void>(
                    builder: (_) => const DebugLogsScreen(),
                  ),
                );
              },
            );
          },
        ),
      ),
      if (isAndroid)
        (
          keywords: <String?>[
            l10n.debugDistributionTitle,
            l10n.debugDistributionSub,
            'Standalone',
            'Play Store',
          ],
          builder: (bool div) => Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    HighlightedText(
                      l10n.debugDistributionTitle,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    HighlightedText(
                      l10n.debugDistributionSub,
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 10),
                    AppleSegmentedControl<AndroidDistributionChannel>(
                      values: const <AndroidDistributionChannel>[
                        AndroidDistributionChannel.standalone,
                        AndroidDistributionChannel.playstore,
                      ],
                      selected: settings.effectiveAndroidDistribution,
                      labelBuilder: (AndroidDistributionChannel c) =>
                          c == AndroidDistributionChannel.standalone
                          ? 'Standalone'
                          : 'Play Store',
                      onChanged: (AndroidDistributionChannel c) {
                        settings.setDebugAndroidDistribution(c);
                        AppLogger.instance.info(
                          'UPDATES',
                          'Debug Android distribution switched to ${c.name}',
                        );
                      },
                    ),
                  ],
                ),
              ),
              if (div)
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Divider(
                    height: 0.6,
                    thickness: 0.6,
                    color: scheme.outlineVariant,
                  ),
                ),
            ],
          ),
        ),
      (
        keywords: <String?>[
          l10n.debugTestUpdatePrompt,
          l10n.debugTestUpdatePromptSub,
        ],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.download,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.debugTestUpdatePrompt,
          subtitle: l10n.debugTestUpdatePromptSub,
          showDivider: div,
          onTap: () => UpdateCheckService.showUpdatePrompt(context, settings),
        ),
      ),
      (
        keywords: <String?>[l10n.debugPlayIntro, l10n.debugPlayIntroSub],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.sparkles,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.debugPlayIntro,
          subtitle: l10n.debugPlayIntroSub,
          showDivider: div,
          onTap: () => FirstLaunchIntro.preview(context),
        ),
      ),
      (
        keywords: <String?>[
          l10n.settingsDebugSeedData,
          l10n.settingsDebugSeedDataSub,
        ],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.sparkles,
          iconColor: AppTheme.incomeColor(scheme.brightness),
          title: l10n.settingsDebugSeedData,
          subtitle: l10n.settingsDebugSeedDataSub,
          showDivider: div,
          onTap: () async {
            await finance.seedDebugSampleData(
              paydayDay: settings.paydayDay,
              estimatedIncome: settings.estimatedMonthlyIncome,
            );
            if (context.mounted) {
              showAppToast(context, l10n.settingsDebugSeedDone);
            }
          },
        ),
      ),
      (
        keywords: <String?>[
          l10n.settingsDebugClearData,
          l10n.settingsDebugClearDataSub,
        ],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.delete,
          iconColor: AppTheme.expenseColor(scheme.brightness),
          title: l10n.settingsDebugClearData,
          subtitle: l10n.settingsDebugClearDataSub,
          showDivider: div,
          onTap: () async {
            await finance.clearAllTransactionsAndEvents();
            if (context.mounted) {
              showAppToast(context, l10n.settingsDebugClearDone);
            }
          },
        ),
      ),
      (
        keywords: <String?>[
          l10n.settingsDebugResetCategories,
          l10n.settingsDebugResetCategoriesSub,
        ],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.tag,
          iconColor: scheme.primary,
          title: l10n.settingsDebugResetCategories,
          subtitle: l10n.settingsDebugResetCategoriesSub,
          showDivider: div,
          onTap: () async {
            await finance.resetCategoriesToDefaults();
            if (context.mounted) {
              showAppToast(context, l10n.settingsDebugResetCategoriesDone);
            }
          },
        ),
      ),
      (
        keywords: <String?>[
          l10n.settingsRestartWizard,
          l10n.settingsRestartWizardSub,
        ],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.repeat,
          iconColor: const Color(0xFFAF52DE),
          title: l10n.settingsRestartWizard,
          subtitle: l10n.settingsRestartWizardSub,
          showDivider: div,
          onTap: settings.restartOnboarding,
        ),
      ),
    ],
  );
}
