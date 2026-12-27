import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/finance_models.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/amount_input_formatter.dart';
import '../../../core/widgets/adaptive_date_picker.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';
import '../../budget/widgets/category_manager_sheet.dart';

/// Modale Apple-HIG per aggiungere, modificare o eliminare un'entrata (+) o un'uscita (-):
/// - **Nuovo movimento (`existing == null`)**: flusso lineare in **2 step**:
///   1) Tipo (Uscita / Entrata) e scelta **Categoria**
///   2) **Importo**, **Descrizione** e **Data** (di default la data attuale, con ruota nativa iOS)
/// - **Modifica movimento (`existing != null`)**: schermata unica compatta con
///   importo colorato in **verde (entrata)** o **rosso (uscita)**.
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

  /// Solo per creazione (`existing == null`): `0` = scegli categoria, `1` = importo, nota, data.
  int _createStep = 0;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    _kind = widget.initialKind;
    _date = widget.initialDate;
    _amountCtrl = TextEditingController(
      text: widget.existing != null
          ? formatEuroAmountInput(widget.existing!.amount)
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
    FocusScope.of(context).unfocus();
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
    final double? amount = parseEuroAmount(_amountCtrl.text);
    if (amount == null || amount <= 0 || _categoryId.isEmpty) return;

    HapticFeedback.mediumImpact();
    if (!_isEditing) {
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
    HapticFeedback.mediumImpact();
    await widget.finance.deleteTransaction(widget.existing!.id);
    if (mounted) Navigator.of(context).pop();
  }

  Widget _buildCreateStepCategory(
    BuildContext context,
    AppLocalizations l10n,
    List<FinanceCategory> cats,
  ) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  EditorialEyebrow('01 / 02 · ${l10n.commonCategory}'),
                  const SizedBox(height: 2),
                  Text(
                    l10n.financeAddTransaction,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.4,
                    ),
                  ),
                ],
              ),
            ),
            TextButton.icon(
              onPressed: () {
                HapticFeedback.selectionClick();
                showCategoryManagerSheet(
                  context: context,
                  finance: widget.finance,
                  initialKind: _kind,
                );
              },
              icon: Icon(PixiiIcons.edit, size: 15),
              label: Text(l10n.commonEdit),
            ),
          ],
        ),
        const SizedBox(height: 14),

        AppleSegmentedControl<TransactionKind>(
          values: const <TransactionKind>[
            TransactionKind.expense,
            TransactionKind.income,
          ],
          selected: _kind,
          labelBuilder: (TransactionKind k) => k == TransactionKind.expense
              ? '−  ${l10n.commonExpenseSingle}'
              : '+  ${l10n.commonIncomeSingle}',
          onChanged: (TransactionKind next) {
            setState(() {
              _kind = next;
              _categoryId = _defaultCategoryFor(next);
            });
          },
        ),
        const SizedBox(height: 18),

        GridView.builder(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.18,
          ),
          itemCount: cats.length,
          itemBuilder: (BuildContext _, int index) {
            final FinanceCategory cat = cats[index];
            final bool selected = cat.id == _categoryId;
            return GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() {
                  _categoryId = cat.id;
                  _createStep = 1;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                decoration: BoxDecoration(
                  color: selected
                      ? scheme.surfaceContainerHighest
                      : scheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: selected ? scheme.primary : scheme.outlineVariant,
                    width: selected ? 1.5 : 0.8,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      width: 36,
                      height: 36,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: cat.color.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Icon(
                        PixiiIcons.resolveCategory(cat.iconKey),
                        size: 18,
                        color: cat.color,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      cat.localizedName(l10n),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: scheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildCreateStepDetails(
    BuildContext context,
    AppLocalizations l10n,
    List<FinanceCategory> cats,
  ) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();
    final FinanceCategory? selectedCat = cats
        .cast<FinanceCategory?>()
        .firstWhere((FinanceCategory? c) => c?.id == _categoryId, orElse: () => null);

    // In creazione l'importo mantiene il colore neutro del testo
    final TextStyle amountTextStyle = tabularAmountStyle(
      TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        letterSpacing: -1.0,
        color: scheme.onSurface,
      ),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () {
                HapticFeedback.selectionClick();
                FocusScope.of(context).unfocus();
                setState(() => _createStep = 0);
              },
              icon: Icon(PixiiIcons.arrowLeft, size: 19),
              style: IconButton.styleFrom(
                backgroundColor: scheme.surfaceContainerHigh,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  EditorialEyebrow('02 / 02 · ${l10n.commonAmount}'),
                  if (selectedCat != null)
                    GestureDetector(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        FocusScope.of(context).unfocus();
                        setState(() => _createStep = 0);
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Icon(
                            PixiiIcons.resolveCategory(selectedCat.iconKey),
                            size: 16,
                            color: selectedCat.color,
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              selectedCat.localizedName(l10n),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                _kind == TransactionKind.income
                    ? '+ ${l10n.commonIncomeSingle}'
                    : '− ${l10n.commonExpenseSingle}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),

        // Importo
        TextField(
          controller: _amountCtrl,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: false,
          ),
          inputFormatters: const <TextInputFormatter>[
            EuroAmountInputFormatter(),
          ],
          textAlign: TextAlign.center,
          style: amountTextStyle,
          decoration: InputDecoration(
            hintText: '0,00',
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
        const SizedBox(height: 16),

        // Descrizione / Nota
        Text(
          '${l10n.commonNote} (${l10n.commonOptional})',
          style: textTheme.labelMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _noteCtrl,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            hintText: l10n.financeNoteHint,
            prefixIcon: Icon(PixiiIcons.tag, size: 18),
          ),
        ),
        const SizedBox(height: 14),

        // Data (default oggi; ruota nativa iOS / calendario Android)
        AppleGroupedCard(
          tintSoft: true,
          padding: EdgeInsets.zero,
          child: AppleListRow(
            icon: PixiiIcons.calendar,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.commonDate,
            trailingText: DateFormat.yMMMd(localeName).format(_date),
            onTap: _pickDate,
          ),
        ),
        const SizedBox(height: 20),

        FilledButton(
          onPressed: _save,
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }

  Widget _buildEditView(
    BuildContext context,
    AppLocalizations l10n,
    List<FinanceCategory> cats,
  ) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();

    // In modifica di un movimento già esistente: verde per entrate, rosso per uscite
    final Color kindColor = _kind == TransactionKind.income
        ? AppTheme.incomeColor(scheme.brightness)
        : AppTheme.expenseColor(scheme.brightness);

    final TextStyle amountTextStyle = tabularAmountStyle(
      TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        letterSpacing: -1.0,
        color: kindColor,
      ),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        // Header
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                l10n.financeEditTransaction,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                ),
              ),
            ),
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
          labelBuilder: (TransactionKind k) => k == TransactionKind.expense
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

        // Importo colorato verde/rosso in base al tipo
        TextField(
          controller: _amountCtrl,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: false,
          ),
          inputFormatters: const <TextInputFormatter>[
            EuroAmountInputFormatter(),
          ],
          textAlign: TextAlign.center,
          style: amountTextStyle,
          decoration: InputDecoration(
            hintText: '0,00',
            hintStyle: amountTextStyle.copyWith(
              color: kindColor.withValues(alpha: 0.42),
            ),
            prefixText: _kind == TransactionKind.income ? '+ ' : '− ',
            prefixStyle: amountTextStyle.copyWith(
              fontSize: 28,
              color: kindColor,
            ),
            suffixText: widget.currencySymbol,
            suffixStyle: amountTextStyle.copyWith(
              fontSize: 26,
              color: kindColor,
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
              onPressed: () {
                HapticFeedback.selectionClick();
                showCategoryManagerSheet(
                  context: context,
                  finance: widget.finance,
                  initialKind: _kind,
                );
              },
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
                onSelected: (_) {
                  HapticFeedback.selectionClick();
                  setState(() => _categoryId = cat.id);
                },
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
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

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
            child: _isEditing
                ? _buildEditView(context, l10n, cats)
                : (_createStep == 0
                    ? _buildCreateStepCategory(context, l10n, cats)
                    : _buildCreateStepDetails(context, l10n, cats)),
          ),
        );
      },
    );
  }
}
