import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/currencies.dart';
import '../../../core/models/finance_models.dart';
import '../../../core/services/app_logger.dart';
import '../../../core/services/import/import_plan.dart';
import '../../../core/services/import/import_reader.dart';
import '../../../core/services/import/import_words.dart';
import '../../../core/services/import/table_reader.dart';
import '../../../core/services/native_file_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/amount_input_formatter.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/success_check.dart';
import '../../../l10n/app_localizations.dart';

/// Reads a register, shows what it found and imports it only when confirmed.
/// Long files show how far the reading is.
class DataImportScreen extends StatefulWidget {
  const DataImportScreen({
    super.key,
    required this.file,
    required this.finance,
    required this.settings,
  });

  final PickedFilePayload file;
  final FinanceController finance;
  final AppSettingsController settings;

  @override
  State<DataImportScreen> createState() => _DataImportScreenState();
}

enum _Stage { reading, failed, preview, saving, done }

class _DataImportScreenState extends State<DataImportScreen> {
  _Stage _stage = _Stage.reading;
  double _progress = 0;
  String _errorCode = '';

  ImportSource? _source;
  ImportReading? _reading;
  ImportPlan? _plan;
  bool? _monthFirst;
  bool _createCategories = true;
  bool _includeForeign = false;

  late final ImportContext _context = ImportContext(
    currencyCode: widget.settings.currency.code,
    currencySymbol: widget.settings.currencySymbol,
    knownCurrencies: <String>{
      for (final AppCurrency c in kCurrencies) ...<String>[
        c.code,
        c.symbol.toUpperCase(),
      ],
    },
    decimals: widget.settings.currency.decimals,
  );

  @override
  void initState() {
    super.initState();
    _open();
  }

  void _onProgress(double fraction) {
    if (mounted) setState(() => _progress = fraction);
  }

  Future<void> _open() async {
    try {
      final ({ImportSource source, ImportReading? reading}) result =
          await ImportReader.open(
        widget.file.bytes,
        _context,
        onProgress: _onProgress,
      );
      if (!mounted) return;
      AppLogger.instance.info(
        'IMPORT',
        'rows=${result.source.rows.length} '
            'columns=${result.source.columns.keys.map((ImportField f) => f.name).join(',')}',
      );
      _source = result.source;
      _show(result.reading, firstTime: true);
    } on ImportFormatException catch (e) {
      _fail(e.code);
    } catch (e) {
      AppLogger.instance.warn('IMPORT', 'Failed: ${e.runtimeType}');
      _fail('unreadable');
    }
  }

  void _fail(String code) {
    if (!mounted) return;
    setState(() {
      _stage = _Stage.failed;
      _errorCode = code;
    });
  }

  void _show(ImportReading? reading, {bool firstTime = false}) {
    _reading = reading;
    _plan = null;
    if (reading != null) {
      ImportPlan plan = _buildPlan(reading);
      // So many names are more likely descriptions than categories.
      if (firstTime && plan.missingCategories.length > 40) {
        _createCategories = false;
        plan = _buildPlan(reading);
      }
      _plan = plan;
    }
    setState(() => _stage = _Stage.preview);
  }

  ImportPlan _buildPlan(ImportReading reading) => ImportPlan.build(
        reading,
        widget.finance,
        createCategories: _createCategories,
        includeForeign: _includeForeign,
      );

  Future<void> _readAgain() async {
    final ImportSource source = _source!;
    if (!source.isUsable) {
      _show(null);
      return;
    }
    setState(() {
      _stage = _Stage.reading;
      _progress = 0;
    });
    final ImportReading reading = await ImportReader.interpret(
      source,
      _context,
      monthFirst: _monthFirst,
      onProgress: _onProgress,
    );
    if (mounted) _show(reading);
  }

  Future<void> _import() async {
    HapticFeedback.mediumImpact();
    setState(() => _stage = _Stage.saving);
    // Lets the new screen fade in before the heavy part.
    await Future<void>.delayed(const Duration(milliseconds: 260));
    await _plan!.apply(widget.finance);
    if (!mounted) return;
    HapticFeedback.mediumImpact();
    setState(() => _stage = _Stage.done);
  }

  Future<void> _chooseColumn(ImportField field) async {
    HapticFeedback.selectionClick();
    final int? choice = await showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _ColumnPicker(
        source: _source!,
        title: _fieldName(AppLocalizations.of(context), field),
        selected: _source!.columns[field],
      ),
    );
    if (choice == null || !mounted) return;
    _source = _source!.withColumn(field, choice < 0 ? null : choice);
    _monthFirst = null;
    await _readAgain();
  }

  static const List<ImportField> _editable = <ImportField>[
    ImportField.date,
    ImportField.amount,
    ImportField.income,
    ImportField.expense,
    ImportField.type,
    ImportField.category,
    ImportField.note,
    ImportField.currency,
  ];

  static String _fieldName(AppLocalizations l10n, ImportField f) => switch (f) {
        ImportField.date => l10n.importFieldDate,
        ImportField.amount => l10n.importFieldAmount,
        ImportField.income => l10n.importFieldIncome,
        ImportField.expense => l10n.importFieldExpense,
        ImportField.type => l10n.importFieldType,
        ImportField.category => l10n.importFieldCategory,
        ImportField.currency => l10n.importFieldCurrency,
        _ => l10n.importFieldNote,
      };

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final int count = _plan?.transactions.length ?? 0;

    return PopScope(
      canPop: _stage != _Stage.saving,
      child: Scaffold(
        body: PremiumBackdrop(
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 20, 6),
                  child: Row(
                    children: <Widget>[
                      IconButton(
                        onPressed: _stage == _Stage.saving
                            ? null
                            : () => Navigator.of(context).pop(),
                        tooltip: l10n.commonBack,
                        icon: Icon(PixiiIcons.close, size: 18),
                        style: IconButton.styleFrom(
                          backgroundColor: scheme.surfaceContainerHigh,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          widget.file.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: switch (_stage) {
                      _Stage.reading => _progressView(
                          l10n.importReading,
                          _progress,
                        ),
                      _Stage.saving => _progressView(l10n.importSaving, null),
                      _Stage.failed => _message(
                          Icon(
                            PixiiIcons.info,
                            size: 44,
                            color: AppTheme.paydayAmber,
                          ),
                          l10n.importErrorTitle,
                          switch (_errorCode) {
                            'old_excel' => l10n.importErrorOldExcel,
                            'empty' => l10n.importErrorEmpty,
                            _ => l10n.importErrorUnreadable,
                          },
                        ),
                      _Stage.done => _message(
                          const SuccessCheck(size: 112),
                          l10n.importDoneTitle,
                          l10n.importSuccessMessage(count),
                        ),
                      _Stage.preview => _preview(l10n, scheme),
                    },
                  ),
                ),
                if (_stage == _Stage.preview && count > 0)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                    child: FilledButton(
                      onPressed: _import,
                      child: Text(l10n.importAction),
                    ),
                  ),
                if (_stage == _Stage.done || _stage == _Stage.failed)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                    child: FilledButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(l10n.commonDone),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _progressView(String label, double? value) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Center(
      key: ValueKey<String>(label),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              label,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.4,
                  ),
            ),
            const SizedBox(height: 22),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: value,
                minHeight: 8,
                backgroundColor: scheme.surfaceContainerHigh,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              value == null ? '' : '${(value * 100).round()}%',
              style: tabularAmountStyle(
                TextStyle(fontSize: 14, color: scheme.onSurfaceVariant),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _message(Widget mark, String title, String body) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    return Center(
      key: ValueKey<String>(title),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
        child: Column(
          children: <Widget>[
            mark,
            const SizedBox(height: 24),
            Text(
              title,
              textAlign: TextAlign.center,
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: -0.6,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              body,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
                height: 1.45,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _preview(AppLocalizations l10n, ColorScheme scheme) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final ImportPlan? plan = _plan;
    final ImportReading? reading = _reading;
    final String locale = Localizations.localeOf(context).toLanguageTag();
    final NumberFormat number = NumberFormat.decimalPattern(locale);

    String title = l10n.importTitle;
    String? subtitle = l10n.importColumnsNeeded;
    if (plan != null) {
      title = plan.transactions.isEmpty
          ? l10n.importNothingTitle
          : l10n.importFoundTitle(plan.transactions.length);
      subtitle = null;
      if (plan.transactions.isNotEmpty) {
        final List<DateTime> days = plan.transactions
            .map((FinanceTransaction t) => t.date)
            .toList()
          ..sort();
        final DateFormat day = DateFormat.yMMMd(locale);
        subtitle = l10n.importPeriod(
          day.format(days.first),
          day.format(days.last),
        );
      }
    }

    Widget line(String label, String value, {Color? color}) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                value,
                style: tabularAmountStyle(
                  TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        );

    Widget option({
      required String title,
      required String subtitle,
      required bool value,
      required ValueChanged<bool> onChanged,
    }) =>
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: AppleGroupedCard(
            padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12.5,
                          height: 1.35,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Switch.adaptive(
                  value: value,
                  onChanged: (bool v) {
                    HapticFeedback.selectionClick();
                    onChanged(v);
                  },
                ),
              ],
            ),
          ),
        );

    String money(double value) =>
        '${formatAmount(value)} ${widget.settings.currencySymbol}';
    final List<(String, int)> skipped = <(String, int)>[
      if (plan != null) (l10n.importSkippedDuplicates, plan.duplicates),
      if (reading != null) ...<(String, int)>[
        (l10n.importSkippedTransfers, reading.transfers),
        (l10n.importSkippedUnfinished, reading.unfinished),
        (l10n.importSkippedUnreadable, reading.unreadable),
      ],
    ].where(((String, int) s) => s.$2 > 0).toList();

    return ListView(
      key: const ValueKey<String>('import-preview'),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      children: <Widget>[
        Text(
          title,
          style: textTheme.headlineSmall?.copyWith(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.7,
          ),
        ),
        if (subtitle != null) ...<Widget>[
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
              height: 1.45,
            ),
          ),
        ],
        if (plan != null && plan.transactions.isNotEmpty) ...<Widget>[
          const SizedBox(height: 18),
          AppleGroupedCard(
            child: Column(
              children: <Widget>[
                line(
                  l10n.importIncomeLine(plan.count(TransactionKind.income)),
                  '+${money(plan.total(TransactionKind.income))}',
                  color: AppTheme.incomeColor(scheme.brightness),
                ),
                line(
                  l10n.importExpenseLine(plan.count(TransactionKind.expense)),
                  '−${money(plan.total(TransactionKind.expense))}',
                  color: AppTheme.expenseColor(scheme.brightness),
                ),
              ],
            ),
          ),
        ],
        if (reading != null && reading.dateOrderUncertain)
          option(
            title: l10n.importMonthFirst,
            subtitle: l10n.importMonthFirstSub,
            value: reading.monthFirst,
            onChanged: (bool v) {
              _monthFirst = v;
              _readAgain();
            },
          ),
        if (plan != null && plan.missingCategories.isNotEmpty)
          option(
            title: l10n.importCreateCategories(plan.missingCategories.length),
            subtitle: plan.missingCategories.take(12).join(', '),
            value: _createCategories,
            onChanged: (bool v) => setState(() {
              _createCategories = v;
              _plan = _buildPlan(reading!);
            }),
          ),
        if (plan != null && plan.foreign > 0)
          option(
            title: l10n.importForeignTitle,
            subtitle: l10n.importForeignSub(
              plan.foreign,
              plan.foreignCurrencies.take(6).join(', '),
            ),
            value: _includeForeign,
            onChanged: (bool v) => setState(() {
              _includeForeign = v;
              _plan = _buildPlan(reading!);
            }),
          ),
        if (skipped.isNotEmpty) ...<Widget>[
          AppleSectionHeader(title: l10n.importSkippedTitle),
          AppleGroupedCard(
            child: Column(
              children: <Widget>[
                for (final (String label, int n) in skipped)
                  line(label, number.format(n)),
              ],
            ),
          ),
        ],
        AppleSectionHeader(title: l10n.importColumnsTitle),
        if (plan != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 10),
            child: Text(
              l10n.importColumnsHint,
              style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant),
            ),
          ),
        AppleGroupedCard(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            children: <Widget>[
              for (final ImportField f in _editable)
                InkWell(
                  onTap: () => _chooseColumn(f),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            _fieldName(l10n, f),
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _source!.columns[f] == null
                                ? '—'
                                : columnTitle(l10n, _source!, _source!.columns[f]!),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.end,
                            style: TextStyle(
                              fontSize: 14,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  static String columnTitle(AppLocalizations l10n, ImportSource s, int column) =>
      column < s.titles.length && s.titles[column].isNotEmpty
          ? s.titles[column]
          : l10n.importColumnNumber(column + 1);
}

/// Columns of the file, each with some of its values. Returns -1 for none.
class _ColumnPicker extends StatelessWidget {
  const _ColumnPicker({
    required this.source,
    required this.title,
    required this.selected,
  });

  final ImportSource source;
  final String title;
  final int? selected;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;

    Widget row(int value, String name, String examples) => ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 4),
          title: Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: examples.isEmpty
              ? null
              : Text(examples, maxLines: 1, overflow: TextOverflow.ellipsis),
          trailing: (selected ?? -1) == value
              ? Icon(PixiiIcons.check, size: 18, color: scheme.primary)
              : null,
          onTap: () => Navigator.of(context).pop(value),
        );

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.4,
                  ),
            ),
            const SizedBox(height: 8),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: <Widget>[
                  row(-1, l10n.importColumnNone, ''),
                  for (int c = 0; c < source.titles.length; c++)
                    row(
                      c,
                      _DataImportScreenState.columnTitle(l10n, source, c),
                      source.rows
                          .take(40)
                          .map((List<String> r) => c < r.length ? r[c] : '')
                          .where((String v) => v.isNotEmpty)
                          .toSet()
                          .take(3)
                          .join(' · '),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
