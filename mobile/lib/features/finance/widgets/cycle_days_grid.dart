import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/finance_models.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/payday_cycle.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';

/// The days of the cycle, stronger in colour the more was spent. Tapping a day
/// shows its total.
class CycleDaysGrid extends StatefulWidget {
  const CycleDaysGrid({
    super.key,
    required this.cycle,
    required this.transactions,
    required this.now,
    required this.formatExpense,
  });

  final PaydayCycle cycle;
  final List<FinanceTransaction> transactions;
  final DateTime now;
  final String Function(double amount) formatExpense;

  @override
  State<CycleDaysGrid> createState() => _CycleDaysGridState();
}

class _CycleDaysGridState extends State<CycleDaysGrid> {
  int? _selected;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool isDark = scheme.brightness == Brightness.dark;
    final String locale = Localizations.localeOf(context).toLanguageTag();
    final Color expense = AppTheme.expenseColor(scheme.brightness);
    final PaydayCycle cycle = widget.cycle;

    final List<double> spent = List<double>.filled(cycle.totalDays, 0);
    for (final FinanceTransaction t in widget.transactions) {
      if (t.kind == TransactionKind.expense) {
        spent[cycle.dayIndex(t.date)] += t.amount;
      }
    }
    final double most = spent.reduce(math.max);
    final int today = cycle.dayIndex(widget.now);
    final int blanks = cycle.start.weekday - 1; // Monday first
    final int rows = (blanks + cycle.totalDays + 6) ~/ 7;
    final DateTime monday = DateTime(2026, 1, 5);
    final TextStyle small =
        TextStyle(fontSize: 11.5, color: scheme.onSurfaceVariant);

    Widget cell(int i) {
      if (i < 0 || i >= cycle.totalDays) return const SizedBox(height: 38);
      final DateTime date = PaydayCycle.addDays(cycle.start, i);
      // Less than proportional, or one large bill would fade all the rest.
      final double strength = spent[i] == 0
          ? 0
          : 0.16 + 0.74 * math.pow(spent[i] / most, 0.75);
      final bool outlined = i == today || i == _selected;
      return Semantics(
        button: true,
        selected: i == _selected,
        label: '${DateFormat.MMMMd(locale).format(date)}, '
            '${widget.formatExpense(spent[i])}',
        excludeSemantics: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            HapticFeedback.selectionClick();
            setState(() => _selected = _selected == i ? null : i);
          },
          child: Container(
            height: 38,
            margin: const EdgeInsets.symmetric(horizontal: 2.5),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: strength > 0
                  ? expense.withValues(alpha: strength)
                  : i > today
                      ? Colors.transparent
                      : scheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(10),
              border: outlined
                  ? Border.all(
                      color: i == _selected
                          ? scheme.primary
                          : scheme.onSurface,
                      width: i == _selected ? 2.2 : 1.6,
                    )
                  : null,
            ),
            child: Text(
              '${date.day}',
              style: TextStyle(
                fontSize: 13,
                fontWeight: outlined ? FontWeight.w700 : FontWeight.w500,
                color: !isDark && strength > 0.66
                    ? Colors.white
                    : strength == 0 && i > today
                        ? scheme.onSurfaceVariant.withValues(alpha: 0.5)
                        : scheme.onSurface,
              ),
            ),
          ),
        ),
      );
    }

    final int? selected = _selected;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            for (int i = 0; i < 7; i++)
              Expanded(
                child: Text(
                  DateFormat.E(locale)
                      .format(PaydayCycle.addDays(monday, i))
                      .substring(0, 2)
                      .toUpperCase(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        for (int row = 0; row < rows; row++)
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Row(
              children: <Widget>[
                for (int col = 0; col < 7; col++)
                  Expanded(child: cell(row * 7 + col - blanks)),
              ],
            ),
          ),
        const SizedBox(height: 8),
        SizedBox(
          height: 20,
          child: selected != null
              ? Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        DateFormat.MMMMd(locale).format(
                          PaydayCycle.addDays(cycle.start, selected),
                        ),
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      widget.formatExpense(spent[selected]),
                      style: tabularAmountStyle(
                        TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: expense,
                        ),
                      ),
                    ),
                  ],
                )
              : Row(
                  children: <Widget>[
                    Text(l10n.financeDaysLess, style: small),
                    const SizedBox(width: 6),
                    for (final double a in <double>[0.16, 0.4, 0.65, 0.9])
                      Container(
                        width: 16,
                        height: 10,
                        margin: const EdgeInsets.only(right: 4),
                        decoration: BoxDecoration(
                          color: expense.withValues(alpha: a),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    const SizedBox(width: 2),
                    Flexible(
                      child: Text(
                        l10n.financeDaysMore,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: small,
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}
