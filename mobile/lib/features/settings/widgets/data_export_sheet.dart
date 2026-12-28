import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/finance_models.dart';
import '../../../core/services/data_transfer_service.dart';
import '../../../core/services/native_file_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/widgets/adaptive_date_picker.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';

/// Opens the data export modal bottom sheet supporting **CSV** and **Excel (`.xlsx`)**
/// across presets: Last 30 days, Last 60 days, Last 365 days, All time, or Custom range.
Future<void> showDataExportSheet({
  required BuildContext context,
  required AppSettingsController settings,
  required FinanceController finance,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (BuildContext sheetCtx) => _DataExportSheet(
      settings: settings,
      finance: finance,
    ),
  );
}

class _DataExportSheet extends StatefulWidget {
  const _DataExportSheet({
    required this.settings,
    required this.finance,
  });

  final AppSettingsController settings;
  final FinanceController finance;

  @override
  State<_DataExportSheet> createState() => _DataExportSheetState();
}

class _DataExportSheetState extends State<_DataExportSheet> {
  ExportFileFormat _format = ExportFileFormat.csv;
  ExportRangePreset _range = ExportRangePreset.last30;
  DateTime _customStart = DateTime.now().subtract(const Duration(days: 30));
  DateTime _customEnd = DateTime.now();
  bool _exporting = false;

  Future<void> _pickDate({required bool isStart}) async {
    final DateTime initial = isStart ? _customStart : _customEnd;
    final DateTime? picked = await showAdaptiveDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked == null) return;
    setState(() {
      if (isStart) {
        _customStart = picked;
        if (_customStart.isAfter(_customEnd)) _customEnd = picked;
      } else {
        _customEnd = picked;
        if (_customEnd.isBefore(_customStart)) _customStart = picked;
      }
    });
  }

  Future<void> _runExport() async {
    if (_exporting) return;
    final AppLocalizations l10n = AppLocalizations.of(context);
    final List<FinanceTransaction> filtered =
        DataTransferService.filterTransactions(
      all: widget.finance.transactions,
      range: _range,
      customStart: _customStart,
      customEnd: _customEnd,
    );

    if (filtered.isEmpty) {
      showAppToast(context, l10n.exportNoTransactions);
      return;
    }

    setState(() => _exporting = true);
    final DateTime now = DateTime.now();
    final String stamp =
        '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}';

    final bool isXlsx = _format == ExportFileFormat.xlsx;
    final Uint8List bytes = isXlsx
        ? DataTransferService.buildXlsxBytes(
            transactions: filtered,
            finance: widget.finance,
            currencySymbol: widget.settings.currencySymbol,
            l10n: l10n,
          )
        : DataTransferService.buildCsvBytes(
            transactions: filtered,
            finance: widget.finance,
            currencySymbol: widget.settings.currencySymbol,
            l10n: l10n,
          );

    final String fileName =
        'Diamond-Aevum_$stamp.${isXlsx ? 'xlsx' : 'csv'}';
    final String mimeType = isXlsx
        ? 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
        : 'text/csv';

    final bool ok = await NativeFileService.exportFile(
      fileName: fileName,
      mimeType: mimeType,
      bytes: bytes,
    );

    if (!mounted) return;
    setState(() => _exporting = false);
    if (ok) {
      Navigator.of(context).pop();
      showAppToast(
        context,
        l10n.exportSuccessMessage(filtered.length),
        icon: PixiiIcons.check,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();

    final List<FinanceTransaction> previewTx =
        DataTransferService.filterTransactions(
      all: widget.finance.transactions,
      range: _range,
      customStart: _customStart,
      customEnd: _customEnd,
    );

    final List<({ExportRangePreset preset, String label})> rangeOptions =
        <({ExportRangePreset preset, String label})>[
      (preset: ExportRangePreset.last30, label: l10n.exportRange30),
      (preset: ExportRangePreset.last60, label: l10n.exportRange60),
      (preset: ExportRangePreset.last365, label: l10n.exportRange365),
      (preset: ExportRangePreset.all, label: l10n.exportRangeAll),
      (preset: ExportRangePreset.custom, label: l10n.exportRangeCustom),
    ];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              EditorialEyebrow(l10n.settingsSectionAdvanced),
              const SizedBox(height: 4),
              Text(
                l10n.exportSheetTitle,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 16),

              Text(
                l10n.exportFormatLabel,
                style: textTheme.labelMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              AppleSegmentedControl<ExportFileFormat>(
                values: const <ExportFileFormat>[
                  ExportFileFormat.csv,
                  ExportFileFormat.xlsx,
                ],
                selected: _format,
                labelBuilder: (ExportFileFormat f) =>
                    f == ExportFileFormat.csv ? 'CSV (.csv)' : 'Excel (.xlsx)',
                onChanged: (ExportFileFormat f) => setState(() => _format = f),
              ),
              const SizedBox(height: 16),

              Text(
                l10n.exportPeriodLabel,
                style: textTheme.labelMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  for (final ({ExportRangePreset preset, String label}) opt
                      in rangeOptions)
                    ChoiceChip(
                      label: Text(opt.label),
                      selected: _range == opt.preset,
                      onSelected: (_) => setState(() => _range = opt.preset),
                    ),
                ],
              ),

              if (_range == ExportRangePreset.custom) ...<Widget>[
                const SizedBox(height: 14),
                AppleGroupedCard(
                  tintSoft: true,
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: <Widget>[
                      AppleListRow(
                        icon: PixiiIcons.calendar,
                        iconColor: scheme.onSurface,
                        useMonochromeIcon: true,
                        title: l10n.exportDateFrom,
                        trailingText:
                            DateFormat.yMMMd(localeName).format(_customStart),
                        onTap: () => _pickDate(isStart: true),
                        showDivider: true,
                      ),
                      AppleListRow(
                        icon: PixiiIcons.calendar,
                        iconColor: scheme.onSurface,
                        useMonochromeIcon: true,
                        title: l10n.exportDateTo,
                        trailingText:
                            DateFormat.yMMMd(localeName).format(_customEnd),
                        onTap: () => _pickDate(isStart: false),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 14),
              AppleGroupedCard(
                tintSoft: true,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: <Widget>[
                    Icon(
                      PixiiIcons.exportFile,
                      size: 17,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.exportCountPreview(previewTx.length),
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w500,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              FilledButton(
                onPressed: _exporting ? null : _runExport,
                child: _exporting
                    ? SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: scheme.onPrimary,
                        ),
                      )
                    : Text(l10n.exportActionButton),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
