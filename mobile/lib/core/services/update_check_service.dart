import 'dart:convert';
import 'dart:io';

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

class RemoteVersionInfo {
  const RemoteVersionInfo({
    required this.version,
    required this.buildNumber,
  });

  final String version;
  final int buildNumber;
}

/// Gestisce il controllo aggiornamenti reale contro `version.json` sul repository
/// e mostra il prompt nativo SOLO quando è effettivamente disponibile una versione
/// più recente rispetto a quella installata (oppure su richiesta in Modalità Debug):
/// - **iOS**: prompt di sistema (`CupertinoAlertDialog`) con solo pulsante `OK`.
/// - **Android `playstore`**: prompt di sistema (`AlertDialog`) con solo pulsante `OK`
///   e nessuna voce "Aggiornamenti app" nelle Impostazioni.
/// - **Android `standalone`**: download e aggiornamento diretto in-app (illustrativo).
class UpdateCheckService {
  UpdateCheckService._();

  static const String kCurrentVersion = '0.1.2';
  static const int kCurrentBuildNumber = 9;
  static const String _versionJsonUrl =
      'https://raw.githubusercontent.com/Shining126/Diamond-Aevum/main/version.json';

  static bool _startupChecked = false;

  static void resetSessionForTests() {
    _startupChecked = false;
  }

  /// Confronta prima il **numero di build** (`remoteBuild > localBuild`), così
  /// anche patch o rebuild con numero di build crescente vengono sempre rilevati;
  /// se il `buildNumber` manca (`0`), confronta `major.minor.patch`.
  static bool isRemoteNewer({
    required String remoteVersion,
    required int remoteBuild,
    String localVersion = kCurrentVersion,
    int localBuild = kCurrentBuildNumber,
  }) {
    if (remoteBuild > 0 && localBuild > 0) {
      return remoteBuild > localBuild;
    }
    final List<int> r = _parseSemver(remoteVersion);
    final List<int> l = _parseSemver(localVersion);
    for (int i = 0; i < 3; i++) {
      if (r[i] > l[i]) return true;
      if (r[i] < l[i]) return false;
    }
    return false;
  }

  static List<int> _parseSemver(String raw) {
    final String cleaned = raw.trim().replaceFirst(RegExp(r'^v'), '').split('-').first;
    final List<String> parts = cleaned.split('.');
    return List<int>.generate(
      3,
      (int i) => i < parts.length ? (int.tryParse(parts[i]) ?? 0) : 0,
    );
  }

  /// Legge `version.json` da GitHub (timeout 4s). Restituisce `null` se offline.
  static Future<RemoteVersionInfo?> fetchRemoteVersion() async {
    if (kIsWeb) return null;
    final HttpClient client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 4);
    try {
      final HttpClientRequest req =
          await client.getUrl(Uri.parse(_versionJsonUrl));
      req.headers.set(HttpHeaders.userAgentHeader, 'Diamond-Aevum/$kCurrentVersion');
      final HttpClientResponse res =
          await req.close().timeout(const Duration(seconds: 4));
      if (res.statusCode != 200) return null;
      final String body = await res.transform(utf8.decoder).join();
      final Object? decoded = jsonDecode(body);
      if (decoded is! Map<String, dynamic>) return null;
      final Map<String, dynamic>? components =
          decoded['components'] as Map<String, dynamic>?;
      final Map<String, dynamic>? mobile =
          components?['mobile'] as Map<String, dynamic>?;
      final String remoteVersion = (mobile?['version'] as String?) ??
          (decoded['version'] as String?) ??
          '';
      final int remoteBuild = (decoded['buildNumber'] as num?)?.toInt() ?? 0;
      if (remoteVersion.isEmpty) return null;
      return RemoteVersionInfo(
        version: remoteVersion,
        buildNumber: remoteBuild,
      );
    } catch (e) {
      AppLogger.instance.info(
        'UPDATES',
        'Remote version check skipped/offline: $e',
      );
      return null;
    } finally {
      client.close(force: true);
    }
  }

  /// Eseguito una volta per sessione all'ingresso in `MainShell`.
  /// Mostra il prompt di aggiornamento SOLO se è davvero disponibile una
  /// versione più recente rispetto a `0.1.1+8`.
  static Future<void> checkOnStartup(
    BuildContext context,
    AppSettingsController settings,
  ) async {
    if (_startupChecked) return;
    _startupChecked = true;

    final AndroidDistributionChannel channel =
        settings.effectiveAndroidDistribution;
    final bool isAndroid =
        !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

    AppLogger.instance.info(
      'UPDATES',
      'Startup check: local=$kCurrentVersion+$kCurrentBuildNumber, platform=${defaultTargetPlatform.name}, androidChannel=${channel.name}',
    );

    if (isAndroid && !settings.isPlayStoreBuild && !settings.autoCheckUpdates) {
      return;
    }

    final RemoteVersionInfo? remote = await fetchRemoteVersion();
    if (remote == null || !context.mounted) return;

    final bool hasUpdate = isRemoteNewer(
      remoteVersion: remote.version,
      remoteBuild: remote.buildNumber,
    );
    AppLogger.instance.info(
      'UPDATES',
      'Remote=${remote.version}+${remote.buildNumber} -> updateAvailable=$hasUpdate',
    );

    if (hasUpdate && context.mounted) {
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
        'Showing iOS system update prompt (OK only)',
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
        'Showing Android Play Store update prompt (OK only)',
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
      'Showing Android Standalone direct update sheet',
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
