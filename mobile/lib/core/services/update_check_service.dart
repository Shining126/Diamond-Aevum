import 'dart:convert';
import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../config/app_distribution.dart';
import '../icons/pixii_icons.dart';
import '../state/app_settings_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/app_toast.dart';
import '../widgets/apple_surface.dart';
import '../widgets/diamond_aevum_logo.dart';
import 'app_logger.dart';
import 'native_alert_service.dart';
import 'native_file_service.dart';

class RemoteVersionInfo {
  const RemoteVersionInfo({
    required this.version,
    required this.buildNumber,
    this.androidDownloadUrl,
    this.changelogByLang = const <String, List<String>>{},
  });

  final String version;
  final int buildNumber;
  final String? androidDownloadUrl;
  final Map<String, List<String>> changelogByLang;

  List<String> changelogForLocale(String langCode) {
    final String normalized = langCode.toLowerCase().split(RegExp(r'[-_]')).first;
    return changelogByLang[normalized] ??
        changelogByLang['en'] ??
        changelogByLang['it'] ??
        (changelogByLang.values.isNotEmpty
            ? changelogByLang.values.first
            : const <String>[]);
  }

  static RemoteVersionInfo? fromJson(Map<String, dynamic> decoded) {
    final Map<String, dynamic>? components =
        decoded['components'] as Map<String, dynamic>?;
    final Map<String, dynamic>? mobile =
        components?['mobile'] as Map<String, dynamic>?;
    final String remoteVersion = (mobile?['version'] as String?) ??
        (decoded['version'] as String?) ??
        '';
    final int remoteBuild = (decoded['buildNumber'] as num?)?.toInt() ?? 0;
    if (remoteVersion.isEmpty) return null;

    final String? downloadUrl = (mobile?['androidDownloadUrl'] as String?) ??
        (decoded['androidDownloadUrl'] as String?);

    final Map<String, List<String>> parsedChangelog = <String, List<String>>{};
    final Object? rawChangelog = mobile?['changelog'] ?? decoded['changelog'];
    if (rawChangelog is Map) {
      for (final MapEntry<Object?, Object?> entry in rawChangelog.entries) {
        final String key = entry.key.toString().toLowerCase();
        if (entry.value is List) {
          parsedChangelog[key] = (entry.value as List<Object?>)
              .map((Object? e) => e?.toString().trim() ?? '')
              .where((String s) => s.isNotEmpty)
              .toList();
        }
      }
    } else if (rawChangelog is List) {
      parsedChangelog['en'] = rawChangelog
          .map((Object? e) => e?.toString().trim() ?? '')
          .where((String s) => s.isNotEmpty)
          .toList();
    }

    return RemoteVersionInfo(
      version: remoteVersion,
      buildNumber: remoteBuild,
      androidDownloadUrl: downloadUrl?.trim().isEmpty ?? true ? null : downloadUrl!.trim(),
      changelogByLang: parsedChangelog,
    );
  }
}

/// Coordinates remote release checks against `version.json` on GitHub:
/// - **iOS**: The system alert (Liquid Glass on iOS 26) with the changelog and an `OK` action.
/// - **Android `playstore`**: Native `AlertDialog` displaying the changelog and an `OK` action.
/// - **Android `standalone`**: Downloads the signed release APK over HTTPS from an
///   allowlisted GitHub release host and invokes the system package installer.
class UpdateCheckService {
  UpdateCheckService._();

  static const String kCurrentVersion = '0.5.0';
  static const int kCurrentBuildNumber = 20;
  static const String _versionJsonUrl =
      'https://raw.githubusercontent.com/Shining126/Diamond-Aevum/main/version.json';
  static const int _maxApkBytes = 200 * 1024 * 1024;
  static const Set<String> _trustedDownloadHosts = <String>{
    'github.com',
    'objects.githubusercontent.com',
    'release-assets.githubusercontent.com',
    'raw.githubusercontent.com',
  };

  static bool _startupChecked = false;

  static void resetSessionForTests() {
    _startupChecked = false;
  }

  /// Verifies that an APK download URL uses HTTPS and points to an official GitHub release host.
  static bool isTrustedDownloadUrl(String rawUrl) {
    final Uri? uri = Uri.tryParse(rawUrl.trim());
    if (uri == null || uri.scheme.toLowerCase() != 'https') return false;
    final String host = uri.host.toLowerCase();
    if (!_trustedDownloadHosts.contains(host)) return false;
    if (host == 'github.com' &&
        !uri.path.toLowerCase().startsWith('/shining126/diamond-aevum/')) {
      return false;
    }
    return true;
  }

  /// Compares build numbers first (`remoteBuild > localBuild`), falling back to
  /// semantic version comparison when build numbers are absent.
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
    final String cleaned =
        raw.trim().replaceFirst(RegExp(r'^v'), '').split('-').first;
    final List<String> parts = cleaned.split('.');
    return List<int>.generate(
      3,
      (int i) => i < parts.length ? (int.tryParse(parts[i]) ?? 0) : 0,
    );
  }

  /// Fetches `version.json` from GitHub over HTTPS (cache-busted, 6s timeout).
  static Future<RemoteVersionInfo?> fetchRemoteVersion() async {
    if (kIsWeb) return null;
    final HttpClient client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 6);
    try {
      final Uri uri = Uri.parse(
        '$_versionJsonUrl?t=${DateTime.now().millisecondsSinceEpoch}',
      );
      final HttpClientRequest req = await client.getUrl(uri);
      req.headers.set(
        HttpHeaders.userAgentHeader,
        'Diamond-Aevum/$kCurrentVersion',
      );
      req.headers.set(HttpHeaders.cacheControlHeader, 'no-cache');
      final HttpClientResponse res =
          await req.close().timeout(const Duration(seconds: 6));
      if (res.statusCode != 200) {
        AppLogger.instance.warn(
          'UPDATES',
          'version.json HTTP ${res.statusCode}',
        );
        return null;
      }
      final String body = await res.transform(utf8.decoder).join();
      final Object? decoded = jsonDecode(body);
      if (decoded is! Map<String, dynamic>) return null;
      return RemoteVersionInfo.fromJson(decoded);
    } catch (e) {
      AppLogger.instance.warn(
        'UPDATES',
        'Remote version check failed/offline: $e',
      );
      return null;
    } finally {
      client.close(force: true);
    }
  }

  /// Downloads the standalone release APK from a verified GitHub HTTPS URL into the app cache.
  static Future<String?> downloadAndroidApk({
    required String url,
    required String versionTag,
    required void Function(double progress) onProgress,
  }) async {
    if (!isTrustedDownloadUrl(url)) {
      AppLogger.instance.error(
        'UPDATES',
        'Rejected untrusted APK download URL: $url',
      );
      return null;
    }
    final String? cacheDir = await NativeFileService.getAppCacheDir();
    if (cacheDir == null || cacheDir.isEmpty) {
      AppLogger.instance.error('UPDATES', 'App cache directory unavailable');
      return null;
    }

    final Directory updatesDir =
        Directory('$cacheDir${Platform.pathSeparator}updates');
    if (!await updatesDir.exists()) {
      await updatesDir.create(recursive: true);
    }
    final String safeTag = versionTag.replaceAll(RegExp(r'[^0-9A-Za-z._-]'), '_');
    final File outFile = File(
      '${updatesDir.path}${Platform.pathSeparator}Diamond-Aevum-$safeTag.apk',
    );
    if (await outFile.exists()) {
      await outFile.delete();
    }

    final HttpClient client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 15);
    try {
      AppLogger.instance.info('UPDATES', 'Downloading APK from $url');
      final HttpClientRequest req = await client.getUrl(Uri.parse(url));
      req.followRedirects = true;
      req.maxRedirects = 6;
      req.headers.set(
        HttpHeaders.userAgentHeader,
        'Diamond-Aevum/$kCurrentVersion',
      );
      final HttpClientResponse res =
          await req.close().timeout(const Duration(seconds: 30));
      if (res.statusCode != 200) {
        AppLogger.instance.error(
          'UPDATES',
          'APK download HTTP ${res.statusCode} for $url',
        );
        return null;
      }

      final int totalBytes = res.contentLength;
      if (totalBytes > _maxApkBytes) {
        AppLogger.instance.error('UPDATES', 'APK exceeds maximum allowed size');
        return null;
      }
      int received = 0;
      final IOSink sink = outFile.openWrite();
      try {
        await for (final List<int> chunk in res) {
          received += chunk.length;
          if (received > _maxApkBytes) {
            throw const FileSystemException('APK download exceeded size limit');
          }
          sink.add(chunk);
          if (totalBytes > 0) {
            onProgress((received / totalBytes).clamp(0.0, 0.99));
          }
        }
        await sink.flush();
      } finally {
        await sink.close();
      }

      if (!await outFile.exists() || await outFile.length() <= 0) {
        return null;
      }
      onProgress(1.0);
      AppLogger.instance.info(
        'UPDATES',
        'APK downloaded successfully ($received bytes): ${outFile.path}',
      );
      return outFile.path;
    } catch (e) {
      AppLogger.instance.error('UPDATES', 'APK download failed: $e');
      return null;
    } finally {
      client.close(force: true);
    }
  }

  /// Runs once per app session when entering `MainShell`.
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
      await showUpdatePrompt(context, settings, remoteInfo: remote);
    }
  }

  /// Displays the platform-appropriate update prompt or standalone installer sheet.
  /// Can also be invoked manually from *Debug Mode → Test update prompt*.
  static Future<void> showUpdatePrompt(
    BuildContext context,
    AppSettingsController settings, {
    RemoteVersionInfo? remoteInfo,
  }) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final String langCode = Localizations.localeOf(context).languageCode;
    final bool isIos = !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

    RemoteVersionInfo? resolved = remoteInfo;
    resolved ??= await fetchRemoteVersion();
    if (!context.mounted) return;

    final List<String> changelog = resolved?.changelogForLocale(langCode) ??
        const <String>[];
    final String changelogPreview = changelog.isEmpty
        ? ''
        : '\n\n${changelog.take(4).map((String line) => '• $line').join('\n')}';

    if (isIos) {
      AppLogger.instance.info(
        'UPDATES',
        'Showing iOS system update prompt (OK only)',
      );
      final String title = resolved != null
          ? '${l10n.updatePromptTitle} (v${resolved.version})'
          : l10n.updatePromptTitle;
      final String message = '${l10n.updatePromptIosBody}$changelogPreview';
      final bool shown = await NativeAlertService.show(
        title: title,
        message: message,
        button: l10n.commonOk,
        dark: Theme.of(context).brightness == Brightness.dark,
      );
      if (shown || !context.mounted) return;
      await showCupertinoDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext dialogCtx) {
          return CupertinoAlertDialog(
            title: Text(title),
            content: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(message),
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
            title: Text(
              resolved != null
                  ? '${l10n.updatePromptTitle} (v${resolved.version})'
                  : l10n.updatePromptTitle,
            ),
            content: Text('${l10n.updatePromptPlayStoreBody}$changelogPreview'),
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

    // Android Standalone: direct signed APK download + native system package installer.
    AppLogger.instance.info(
      'UPDATES',
      'Showing Android Standalone direct update sheet',
    );
    await _showStandaloneUpdateSheet(
      context,
      remoteInfo: resolved,
      langCode: langCode,
    );
  }

  static Future<void> _showStandaloneUpdateSheet(
    BuildContext context, {
    required RemoteVersionInfo? remoteInfo,
    required String langCode,
  }) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    double progress = 0;
    bool downloading = false;
    String? downloadedApkPath;
    String? errorMsg;

    final String targetVersion = remoteInfo?.version ?? kCurrentVersion;
    final int targetBuild = remoteInfo?.buildNumber ?? kCurrentBuildNumber;
    final String? downloadUrl = remoteInfo?.androidDownloadUrl;
    final List<String> changelog =
        remoteInfo?.changelogForLocale(langCode) ?? const <String>[];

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
                child: SingleChildScrollView(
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
                                    '${l10n.appName} v$targetVersion (build $targetBuild)',
                                    style: textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    errorMsg ??
                                        (downloadedApkPath != null
                                            ? l10n.updateStandaloneReadyBody
                                            : l10n.updatePromptStandaloneBody),
                                    style: textTheme.bodySmall?.copyWith(
                                      color: errorMsg != null
                                          ? AppTheme.expenseColor(
                                              scheme.brightness,
                                            )
                                          : downloadedApkPath != null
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

                      if (changelog.isNotEmpty) ...<Widget>[
                        const SizedBox(height: 14),
                        AppleGroupedCard(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              EditorialEyebrow(l10n.updateChangelogTitle),
                              const SizedBox(height: 8),
                              for (final String item in changelog)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 5),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        '•  ',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: scheme.primary,
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          item,
                                          style: textTheme.bodySmall?.copyWith(
                                            color: scheme.onSurface,
                                            height: 1.38,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],

                      if (downloading || downloadedApkPath != null) ...<Widget>[
                        const SizedBox(height: 14),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: downloadedApkPath != null
                                ? 1.0
                                : (progress > 0 ? progress : null),
                            minHeight: 7,
                            backgroundColor: scheme.surfaceContainerHigh,
                          ),
                        ),
                      ],
                      const SizedBox(height: 18),
                      FilledButton.icon(
                        onPressed: downloading
                            ? null
                            : () async {
                                HapticFeedback.selectionClick();
                                if (downloadedApkPath != null) {
                                  final String status =
                                      await NativeFileService.installApk(
                                    downloadedApkPath!,
                                  );
                                  if (!ctx.mounted) return;
                                  if (status == 'needs_permission') {
                                    showAppToast(
                                      context,
                                      l10n.updateInstallPermissionToast,
                                      icon: PixiiIcons.download,
                                    );
                                  } else if (status == 'started') {
                                    Navigator.of(sheetCtx).pop();
                                  }
                                  return;
                                }

                                if (downloadUrl == null || downloadUrl.isEmpty) {
                                  setLocal(
                                    () => errorMsg = l10n.updateDownloadFailed,
                                  );
                                  return;
                                }

                                setLocal(() {
                                  downloading = true;
                                  errorMsg = null;
                                  progress = 0.02;
                                });

                                final String? apkPath =
                                    await downloadAndroidApk(
                                  url: downloadUrl,
                                  versionTag: 'v$targetVersion',
                                  onProgress: (double p) {
                                    if (ctx.mounted) {
                                      setLocal(() => progress = p);
                                    }
                                  },
                                );

                                if (!ctx.mounted) return;
                                if (apkPath == null) {
                                  setLocal(() {
                                    downloading = false;
                                    errorMsg = l10n.updateDownloadFailed;
                                  });
                                  return;
                                }

                                setLocal(() {
                                  downloading = false;
                                  downloadedApkPath = apkPath;
                                });

                                final String installStatus =
                                    await NativeFileService.installApk(apkPath);
                                if (!ctx.mounted) return;
                                if (installStatus == 'needs_permission') {
                                  showAppToast(
                                    context,
                                    l10n.updateInstallPermissionToast,
                                    icon: PixiiIcons.download,
                                  );
                                }
                              },
                        icon: Icon(
                          downloadedApkPath != null
                              ? PixiiIcons.check
                              : PixiiIcons.download,
                          size: 18,
                        ),
                        label: Text(
                          downloadedApkPath != null
                              ? l10n.updateInstallNowAction
                              : l10n.updateStandaloneDownloadAction,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
