import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../config/app_distribution.dart';
import '../icons/pixii_icons.dart';
import '../state/app_settings_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/apple_surface.dart';
import '../widgets/diamond_aevum_logo.dart';
import 'app_logger.dart';

/// Gestisce il controllo aggiornamenti all'avvio e il prompt nativo in base
/// alla piattaforma e al canale di distribuzione:
/// - **iOS**: prompt di sistema (`CupertinoAlertDialog`) con solo pulsante `OK`
///   (al momento a scopo illustrativo).
/// - **Android `playstore`**: prompt di sistema (`AlertDialog`) con solo pulsante `OK`
///   e nessuna voce "Aggiornamenti app" nelle Impostazioni.
/// - **Android `standalone`**: download e aggiornamento diretto in-app (illustrativo).
class UpdateCheckService {
  UpdateCheckService._();

  static bool _startupChecked = false;

  static void resetSessionForTests() {
    _startupChecked = false;
  }

  /// Eseguito una volta per sessione all'ingresso in `MainShell`.
  static Future<void> checkOnStartup(
    BuildContext context,
    AppSettingsController settings,
  ) async {
    if (_startupChecked) return;
    _startupChecked = true;

    final bool isIos = !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;
    final bool isAndroid =
        !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
    final AndroidDistributionChannel channel =
        settings.effectiveAndroidDistribution;

    AppLogger.instance.info(
      'UPDATES',
      'Startup update check: platform=${defaultTargetPlatform.name}, androidChannel=${channel.name}, autoCheck=${settings.autoCheckUpdates}',
    );

    // Su iOS (a scopo illustrativo) e su Android Play Store mostriamo il prompt
    // informativo di sistema con solo "OK".
    if (isIos || (isAndroid && settings.isPlayStoreBuild)) {
      await Future<void>.delayed(const Duration(milliseconds: 550));
      if (!context.mounted) return;
      await showUpdatePrompt(context, settings);
    }
  }

  /// Mostra il prompt / flusso di aggiornamento coerente con piattaforma e canale.
  /// Richiamabile anche manualmente da *Modalità Debug → Testa prompt aggiornamento*.
  static Future<void> showUpdatePrompt(
    BuildContext context,
    AppSettingsController settings,
  ) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final bool isIos = !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

    if (isIos) {
      AppLogger.instance.info(
        'UPDATES',
        'Showing illustrative iOS system update prompt (OK only)',
      );
      await showCupertinoDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext dialogCtx) {
          return CupertinoAlertDialog(
            title: Text(l10n.updatePromptTitle),
            content: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(l10n.updatePromptIosBody),
            ),
            actions: <Widget>[
              CupertinoDialogAction(
                isDefaultAction: true,
                onPressed: () => Navigator.of(dialogCtx).pop(),
                child: Text(l10n.commonOk),
              ),
            ],
          );
        },
      );
      return;
    }

    if (settings.isPlayStoreBuild) {
      AppLogger.instance.info(
        'UPDATES',
        'Showing illustrative Android Play Store update prompt (OK only)',
      );
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext dialogCtx) {
          return AlertDialog(
            title: Text(l10n.updatePromptTitle),
            content: Text(l10n.updatePromptPlayStoreBody),
            actions: <Widget>[
              TextButton(
                onPressed: () => Navigator.of(dialogCtx).pop(),
                child: Text(l10n.commonOk),
              ),
            ],
          );
        },
      );
      return;
    }

    // Android Standalone (versione scaricata online): download & aggiornamento diretto
    AppLogger.instance.info(
      'UPDATES',
      'Showing illustrative Android Standalone direct update sheet',
    );
    await _showStandaloneUpdateSheet(context);
  }

  static Future<void> _showStandaloneUpdateSheet(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    double progress = 0;
    bool downloading = false;
    bool downloaded = false;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (BuildContext sheetCtx) {
        final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
        final TextTheme textTheme = Theme.of(sheetCtx).textTheme;

        return StatefulBuilder(
          builder: (BuildContext ctx, StateSetter setLocal) {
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
                      l10n.updatePromptTitle,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 14),
                    AppleGroupedCard(
                      tintSoft: true,
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: <Widget>[
                          const DiamondAevumLogo(
                            size: 42,
                            showSurfaceTile: true,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  '${l10n.appName} · Standalone',
                                  style: textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  downloaded
                                      ? l10n.updateStandaloneReadyBody
                                      : l10n.updatePromptStandaloneBody,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: downloaded
                                        ? AppTheme.incomeColor(
                                            scheme.brightness,
                                          )
                                        : scheme.onSurfaceVariant,
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (downloading || downloaded) ...<Widget>[
                      const SizedBox(height: 14),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: downloaded ? 1.0 : progress,
                          minHeight: 7,
                          backgroundColor: scheme.surfaceContainerHigh,
                        ),
                      ),
                    ],
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      onPressed: downloading
                          ? null
                          : downloaded
                              ? () => Navigator.of(sheetCtx).pop()
                              : () async {
                                  setLocal(() {
                                    downloading = true;
                                    progress = 0.15;
                                  });
                                  AppLogger.instance.info(
                                    'UPDATES',
                                    'Simulating direct standalone APK download',
                                  );
                                  for (final double step in const <double>[
                                    0.38,
                                    0.67,
                                    0.91,
                                    1.0,
                                  ]) {
                                    await Future<void>.delayed(
                                      const Duration(milliseconds: 220),
                                    );
                                    if (!ctx.mounted) return;
                                    setLocal(() => progress = step);
                                  }
                                  if (!ctx.mounted) return;
                                  setLocal(() {
                                    downloading = false;
                                    downloaded = true;
                                  });
                                },
                      icon: Icon(
                        downloaded ? PixiiIcons.check : PixiiIcons.download,
                        size: 18,
                      ),
                      label: Text(
                        downloaded
                            ? l10n.commonOk
                            : l10n.updateStandaloneDownloadAction,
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
}
