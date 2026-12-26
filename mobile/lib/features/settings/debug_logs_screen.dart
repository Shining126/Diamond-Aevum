import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/services/app_logger.dart';
import '../../core/services/native_file_service.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_toast.dart';
import '../../core/widgets/apple_surface.dart';
import '../../l10n/app_localizations.dart';

/// Visualizzatore ed esportatore dei **Log di sistema** accessibile
/// esclusivamente quando la **Modalità Debug** è attiva.
class DebugLogsScreen extends StatefulWidget {
  const DebugLogsScreen({super.key});

  @override
  State<DebugLogsScreen> createState() => _DebugLogsScreenState();
}

enum _LogFilter { all, info, warn, error }

class _DebugLogsScreenState extends State<DebugLogsScreen> {
  _LogFilter _filter = _LogFilter.all;
  bool _exporting = false;

  Future<void> _exportLogs() async {
    if (_exporting) return;
    final AppLocalizations l10n = AppLocalizations.of(context);
    setState(() => _exporting = true);

    final String stamp = DateFormat('yyyy-MM-dd_HHmm').format(DateTime.now());
    final String fileName = 'diamond_aevum_logs_$stamp.log';
    final Uint8List bytes = AppLogger.instance.exportAsBytes();

    final bool ok = await NativeFileService.exportFile(
      fileName: fileName,
      mimeType: 'text/plain',
      bytes: bytes,
    );

    if (!mounted) return;
    setState(() => _exporting = false);
    if (ok) {
      showAppToast(
        context,
        l10n.debugLogsExportedToast,
        icon: PixiiIcons.check,
      );
    }
  }

  Future<void> _clearLogs() async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    await AppLogger.instance.clear();
    if (mounted) {
      showAppToast(context, l10n.debugLogsClearedToast);
    }
  }

  Color _levelColor(AppLogLevel level, ColorScheme scheme) {
    return switch (level) {
      AppLogLevel.info => scheme.primary,
      AppLogLevel.warn => AppTheme.paydayAmber,
      AppLogLevel.error => AppTheme.expenseColor(scheme.brightness),
    };
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: AppLogger.instance,
      builder: (BuildContext context, Widget? _) {
        final List<AppLogEntry> all = AppLogger.instance.entries;
        final List<AppLogEntry> filtered = all
            .where((AppLogEntry e) {
              return switch (_filter) {
                _LogFilter.all => true,
                _LogFilter.info => e.level == AppLogLevel.info,
                _LogFilter.warn => e.level == AppLogLevel.warn,
                _LogFilter.error => e.level == AppLogLevel.error,
              };
            })
            .toList()
            .reversed
            .toList();

        return Scaffold(
          body: PremiumBackdrop(
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                    child: Row(
                      children: <Widget>[
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: Icon(PixiiIcons.arrowLeft, size: 20),
                          style: IconButton.styleFrom(
                            backgroundColor: scheme.surfaceContainerHigh,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              EditorialEyebrow(l10n.settingsSectionDebug),
                              Text(
                                l10n.debugLogsTitle,
                                style: textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: _clearLogs,
                          tooltip: l10n.debugLogsClearAction,
                          icon: Icon(
                            PixiiIcons.delete,
                            size: 19,
                            color: AppTheme.expenseColor(scheme.brightness),
                          ),
                          style: IconButton.styleFrom(
                            backgroundColor: scheme.surfaceContainerHigh,
                          ),
                        ),
                        const SizedBox(width: 8),
                        SoftPillButton(
                          icon: PixiiIcons.exportFile,
                          label: l10n.debugLogsExportAction,
                          filledDark: true,
                          onTap: _exporting ? () {} : _exportLogs,
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 6, 20, 12),
                    child: AppleSegmentedControl<_LogFilter>(
                      values: const <_LogFilter>[
                        _LogFilter.all,
                        _LogFilter.info,
                        _LogFilter.warn,
                        _LogFilter.error,
                      ],
                      selected: _filter,
                      labelBuilder: (_LogFilter f) => switch (f) {
                        _LogFilter.all => l10n.financeAllFilter,
                        _LogFilter.info => 'Info',
                        _LogFilter.warn => 'Warn',
                        _LogFilter.error => 'Error',
                      },
                      onChanged: (_LogFilter f) => setState(() => _filter = f),
                    ),
                  ),

                  Expanded(
                    child: filtered.isEmpty
                        ? Center(
                            child: Text(
                              l10n.debugLogsEmpty,
                              style: textTheme.bodyMedium?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                            itemCount: filtered.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 8),
                            itemBuilder: (BuildContext _, int index) {
                              final AppLogEntry entry = filtered[index];
                              final Color lvlColor =
                                  _levelColor(entry.level, scheme);
                              final String timeStr =
                                  DateFormat('HH:mm:ss.SSS')
                                      .format(entry.timestamp);
                              final String dateStr =
                                  DateFormat('dd/MM').format(entry.timestamp);

                              return AppleGroupedCard(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 11,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Row(
                                      children: <Widget>[
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 7,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color:
                                                lvlColor.withValues(alpha: 0.14),
                                            borderRadius:
                                                BorderRadius.circular(6),
                                          ),
                                          child: Text(
                                            entry.levelLabel,
                                            style: TextStyle(
                                              fontFamily: 'monospace',
                                              fontSize: 10,
                                              fontWeight: FontWeight.w700,
                                              color: lvlColor,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 7),
                                        Text(
                                          entry.tag,
                                          style: TextStyle(
                                            fontFamily: 'monospace',
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: scheme.onSurface,
                                          ),
                                        ),
                                        const Spacer(),
                                        Text(
                                          '$dateStr · $timeStr',
                                          style: TextStyle(
                                            fontFamily: 'monospace',
                                            fontSize: 10.5,
                                            color: scheme.onSurfaceVariant,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    SelectableText(
                                      entry.message,
                                      style: TextStyle(
                                        fontFamily: 'monospace',
                                        fontSize: 12,
                                        height: 1.4,
                                        color: scheme.onSurface,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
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
}
