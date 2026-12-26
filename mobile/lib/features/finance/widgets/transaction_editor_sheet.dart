import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/finance_models.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/adaptive_date_picker.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';
import '../../budget/widgets/category_manager_sheet.dart';

/// Modale Apple-HIG per aggiungere, modificare o eliminare un'entrata (+) o un'uscita (-).
Future<void> showTransactionEditorSheet({
  required BuildContext context,
  required FinanceController finance,
  required String currencySymbol,
  FinanceTransaction? existing,
  TransactionKind initialKind = TransactionKind.expense,
  DateTime? initialDate,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (BuildContext sheetContext) {
      return _TransactionEditorSheet(
        finance: finance,
        currencySymbol: currencySymbol,
        existing: existing,
        initialKind: existing?.kind ?? initialKind,
        initialDate: existing?.date ?? initialDate ?? DateTime.now(),
      );
    },
  );
}

class _TransactionEditorSheet extends StatefulWidget {
  const _TransactionEditorSheet({
    required this.finance,
    required this.currencySymbol,
    required this.existing,
    required this.initialKind,
    required this.initialDate,
  });

  final FinanceController finance;
  final String currencySymbol;
  final FinanceTransaction? existing;
  final TransactionKind initialKind;
  final DateTime initialDate;

  @override
  State<_TransactionEditorSheet> createState() =>
      _TransactionEditorSheetState();
}

class _TransactionEditorSheetState extends State<_TransactionEditorSheet> {
  late TransactionKind _kind;
  late String _categoryId;
  late DateTime _date;
  late final TextEditingController _amountCtrl;
  late final TextEditingController _noteCtrl;

  @override
  void initState() {
    super.initState();
    _kind = widget.initialKind;
    _date = widget.initialDate;
    _amountCtrl = TextEditingController(
      text: widget.existing != null
          ? widget.existing!.amount.toStringAsFixed(
              widget.existing!.amount.truncateToDouble() ==
                      widget.existing!.amount
                  ? 0
                  : 2,
            )
          : '',
    );
    _noteCtrl = TextEditingController(text: widget.existing?.note ?? '');
    _categoryId = widget.existing?.categoryId ?? _defaultCategoryFor(_kind);
  }

  String _defaultCategoryFor(TransactionKind kind) {
    final List<FinanceCategory> cats = widget.finance.categoriesByKind(kind);
    return cats.isNotEmpty ? cats.first.id : '';
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showAdaptiveDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _date = picked);
    }
  }

  Future<void> _save() async {
    final double? amount = double.tryParse(
      _amountCtrl.text.trim().replaceAll(',', '.'),
    );
    if (amount == null || amount <= 0 || _categoryId.isEmpty) return;

    if (widget.existing == null) {
      await widget.finance.addTransaction(
        kind: _kind,
        categoryId: _categoryId,
        amount: amount,
        date: _date,
        note: _noteCtrl.text,
      );
    } else {
      await widget.finance.updateTransaction(
        widget.existing!.copyWith(
          kind: _kind,
          categoryId: _categoryId,
          amount: amount,
          date: _date,
          note: _noteCtrl.text,
        ),
      );
    }
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    if (widget.existing == null) return;
    await widget.finance.deleteTransaction(widget.existing!.id);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();
    final TextStyle amountTextStyle = tabularAmountStyle(
      TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        letterSpacing: -1.0,
        color: scheme.onSurface,
      ),
    );

    return AnimatedBuilder(
      animation: widget.finance,
      builder: (BuildContext context, Widget? _) {
        final List<FinanceCategory> cats =
            widget.finance.categoriesByKind(_kind);
        if (cats.isNotEmpty &&
            !cats.any((FinanceCategory c) => c.id == _categoryId)) {
          _categoryId = cats.first.id;
        }

        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 4,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // Header
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        widget.existing == null
                            ? l10n.financeAddTransaction
                            : l10n.financeEditTransaction,
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.4,
                        ),
                      ),
                    ),
                    if (widget.existing != null)
                      IconButton(
                        onPressed: _delete,
                        tooltip: l10n.commonDelete,
                        icon: Icon(
                          PixiiIcons.delete,
                          color: AppTheme.expenseColor(scheme.brightness),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 14),

                // Toggle Uscita (-) / Entrata (+)
                AppleSegmentedControl<TransactionKind>(
                  values: const <TransactionKind>[
                    TransactionKind.expense,
                    TransactionKind.income,
                  ],
                  selected: _kind,
                  labelBuilder: (TransactionKind k) =>
                      k == TransactionKind.expense
                          ? '−  ${l10n.commonExpenseSingle}'
                          : '+  ${l10n.commonIncomeSingle}',
                  onChanged: (TransactionKind next) {
                    setState(() {
                      _kind = next;
                      _categoryId = _defaultCategoryFor(next);
                    });
                  },
                ),
                const SizedBox(height: 16),

                // Importo grande tabellare (solo numeri, stesso font tra placeholder e digitazione, colore neutro)
                TextField(
                  controller: _amountCtrl,
                  autofocus: widget.existing == null,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: false,
                  ),
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d*[.,]?\d{0,2}'),
                    ),
                  ],
                  textAlign: TextAlign.center,
                  style: amountTextStyle,
                  decoration: InputDecoration(
                    hintText: '0.00',
                    hintStyle: amountTextStyle.copyWith(
                      color: scheme.onSurfaceVariant.withValues(alpha: 0.48),
                    ),
                    prefixText: _kind == TransactionKind.income ? '+ ' : '− ',
                    prefixStyle: amountTextStyle.copyWith(
                      fontSize: 28,
                      color: scheme.onSurfaceVariant,
                    ),
                    suffixText: widget.currencySymbol,
                    suffixStyle: amountTextStyle.copyWith(
                      fontSize: 26,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // Selezione categoria
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.commonCategory,
                        style: textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () => showCategoryManagerSheet(
                        context: context,
                        finance: widget.finance,
                        initialKind: _kind,
                      ),
                      icon: Icon(PixiiIcons.edit, size: 15),
                      label: Text(l10n.commonEdit),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    for (final FinanceCategory cat in cats)
                      ChoiceChip(
                        label: Text(cat.localizedName(l10n)),
                        avatar: Icon(
                          PixiiIcons.resolveCategory(cat.iconKey),
                          size: 16,
                          color: cat.color,
                        ),
                        selected: _categoryId == cat.id,
                        onSelected: (_) => setState(() => _categoryId = cat.id),
                      ),
                  ],
                ),
                const SizedBox(height: 16),

                // Data
                AppleGroupedCard(
                  padding: EdgeInsets.zero,
                  child: AppleListRow(
                    icon: PixiiIcons.calendar,
                    iconColor: scheme.primary,
                    title: l10n.commonDate,
                    trailingText: DateFormat.yMMMd(localeName).format(_date),
                    onTap: _pickDate,
                  ),
                ),
                const SizedBox(height: 12),

                // Nota
                TextField(
                  controller: _noteCtrl,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    labelText: '${l10n.commonNote} (${l10n.commonOptional})',
                    hintText: l10n.financeNoteHint,
                    prefixIcon: Icon(PixiiIcons.tag, size: 18),
                  ),
                ),
                const SizedBox(height: 18),

                FilledButton(
                  onPressed: _save,
                  child: Text(l10n.commonSave),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
