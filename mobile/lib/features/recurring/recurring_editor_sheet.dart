import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/models/finance_models.dart';
import '../../core/models/recurring_payment.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/state/finance_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/amount_input_formatter.dart';
import '../../core/utils/payday_cycle.dart';
import '../../core/widgets/adaptive_date_picker.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/category_strip.dart';
import '../../l10n/app_localizations.dart';
import 'recurring_screen.dart';

/// Creates a recurring payment, or changes and deletes [existing].
Future<void> showRecurringEditorSheet({
  required BuildContext context,
  required AppSettingsController settings,
  required FinanceController finance,
  RecurringPayment? existing,
}) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _RecurringEditorSheet(
        settings: settings,
        finance: finance,
        existing: existing,
      ),
    );

class _RecurringEditorSheet extends StatefulWidget {
  const _RecurringEditorSheet({
    required this.settings,
    required this.finance,
    required this.existing,
  });

  final AppSettingsController settings;
  final FinanceController finance;
  final RecurringPayment? existing;

  @override
  State<_RecurringEditorSheet> createState() => _RecurringEditorSheetState();
}

class _RecurringEditorSheetState extends State<_RecurringEditorSheet> {
  late final RecurringPayment? _existing = widget.existing;
  late TransactionKind _kind = _existing?.kind ?? TransactionKind.expense;
  late String _categoryId = _existing?.categoryId ?? '';
  late RepeatEvery _every = _existing?.every ?? RepeatEvery.month;
  late DateTime _next =
      _existing?.next ?? PaydayCycle.dateOnly(DateTime.now());
  late final TextEditingController _amount = TextEditingController(
    text: _existing == null ? '' : formatEuroAmountInput(_existing.amount),
  );
  late final TextEditingController _note =
      TextEditingController(text: _existing?.note ?? '');

  double get _parsedAmount => parseEuroAmount(_amount.text) ?? 0;
  bool get _complete =>
      _parsedAmount > 0 &&
      widget.finance.categoryById(_categoryId)?.kind == _kind;

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickNext() async {
    FocusScope.of(context).unfocus();
    final DateTime today = PaydayCycle.dateOnly(DateTime.now());
    final DateTime? picked = await showAdaptiveDatePicker(
      context: context,
      initialDate: _next,
      // The past is not filled in: those payments may already be recorded.
      firstDate: _next.isBefore(today) ? _next : today,
      lastDate: DateTime(today.year + 5, today.month, today.day),
    );
    if (picked != null && mounted) {
      setState(() => _next = PaydayCycle.dateOnly(picked));
    }
  }

  Future<void> _save() async {
    HapticFeedback.mediumImpact();
    final RecurringPayment? old = _existing;
    // With the same dates the count goes on, and the 31st stays the 31st.
    final bool sameDates =
        old != null && old.every == _every && old.next == _next;
    await widget.finance.saveRecurring(
      RecurringPayment(
        id: old?.id ?? 'rec_${DateTime.now().microsecondsSinceEpoch}',
        kind: _kind,
        categoryId: _categoryId,
        amount: _parsedAmount.abs(),
        note: _note.text.trim(),
        every: _every,
        first: sameDates ? old.first : _next,
        registered: sameDates ? old.registered : 0,
      ),
    );
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    HapticFeedback.mediumImpact();
    await widget.finance.deleteRecurring(_existing!.id);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();
    final TextStyle? label = textTheme.labelMedium?.copyWith(
      color: scheme.onSurfaceVariant,
      fontWeight: FontWeight.w600,
    );
    final TextStyle amountStyle = tabularAmountStyle(
      TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        letterSpacing: -1,
        color: scheme.onSurface,
      ),
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        4,
        20,
        MediaQuery.viewInsetsOf(context).bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              l10n.recurringTitle,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.4,
              ),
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
              onChanged: (TransactionKind k) => setState(() {
                if (_kind != k) _categoryId = '';
                _kind = k;
              }),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _amount,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: const <TextInputFormatter>[
                EuroAmountInputFormatter(),
              ],
              textAlign: TextAlign.center,
              style: amountStyle,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: '0,00',
                floatingLabelBehavior: FloatingLabelBehavior.always,
                hintStyle: amountStyle.copyWith(
                  color: scheme.onSurfaceVariant.withValues(alpha: 0.48),
                ),
                suffixText: widget.settings.currencySymbol,
              ),
            ),
            const SizedBox(height: 14),
            Text(l10n.commonCategory, style: label),
            const SizedBox(height: 6),
            CategoryStrip(
              key: ValueKey<TransactionKind>(_kind),
              categories: widget.finance.categoriesForPicking(_kind),
              selectedId: _categoryId,
              onSelected: (String id) => setState(() => _categoryId = id),
            ),
            const SizedBox(height: 14),
            Text('${l10n.commonNote} (${l10n.commonOptional})', style: label),
            const SizedBox(height: 6),
            TextField(
              controller: _note,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: l10n.recurringNoteHint,
                prefixIcon: Icon(PixiiIcons.tag, size: 18),
              ),
            ),
            const SizedBox(height: 14),
            Text(l10n.recurringEveryLabel, style: label),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: <Widget>[
                for (final RepeatEvery every in RepeatEvery.values)
                  ChoiceChip(
                    label: Text(repeatLabel(every, l10n)),
                    selected: _every == every,
                    onSelected: (_) => setState(() => _every = every),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            AppleGroupedCard(
              tintSoft: true,
              padding: EdgeInsets.zero,
              child: AppleListRow(
                icon: PixiiIcons.calendar,
                iconColor: scheme.onSurface,
                useMonochromeIcon: true,
                title: l10n.recurringNextLabel,
                trailingText: DateFormat.yMMMd(localeName).format(_next),
                onTap: _pickNext,
              ),
            ),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: _complete ? _save : null,
              child: Text(l10n.commonSave),
            ),
            if (_existing != null) ...<Widget>[
              const SizedBox(height: 6),
              TextButton(
                onPressed: _delete,
                child: Text(
                  l10n.commonDelete,
                  style: TextStyle(
                    color: AppTheme.expenseColor(scheme.brightness),
                  ),
                ),
              ),
              Text(
                l10n.recurringDeleteNote,
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
