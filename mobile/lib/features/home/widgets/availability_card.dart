import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/finance_models.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/payday_cycle.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/utils/amount_input_formatter.dart';
import '../../../l10n/app_localizations.dart';

/// What is left of the current cycle, how long until payday and the difference
/// with the cycle before, when there was one.
class AvailabilityCard extends StatelessWidget {
  const AvailabilityCard({
    super.key,
    required this.settings,
    required this.finance,
    required this.now,
  });

  final AppSettingsController settings;
  final FinanceController finance;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String currency = settings.currencySymbol;
    final Color incomeCol = AppTheme.incomeColor(scheme.brightness);
    final Color expenseCol = AppTheme.expenseColor(scheme.brightness);

    final PaydayCycle cycle = PaydayCycle.forDate(now, settings.paydayDay);
    final double income = finance.totalIncomeInCycle(cycle);
    final double expense = finance.totalExpenseInCycle(cycle);
    final double balance = income - expense;
    final int daysLeft = cycle.daysRemainingFrom(now);
    final double upcoming = finance.upcomingExpensesIn(cycle, now);

    // Previous payday cycle delta: displayed only when transactions exist in the prior cycle.
    final PaydayCycle prevCycle = PaydayCycle.forDate(
      now,
      settings.paydayDay,
      monthOffset: -1,
    );
    final List<FinanceTransaction> prevCycleTransactions = finance
        .transactionsInCycle(prevCycle);
    final bool hasPrevCycleData = prevCycleTransactions.isNotEmpty;
    final double prevBalance = hasPrevCycleData
        ? finance.totalIncomeInCycle(prevCycle) -
              finance.totalExpenseInCycle(prevCycle)
        : 0;
    final double diffVsPrev = balance - prevBalance;

    return AppleGroupedCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(child: EditorialEyebrow(l10n.homeCycleNet)),
              if (settings.amountsHidden)
                GestureDetector(
                  onTap: settings.toggleAmountsHidden,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Icon(
                      PixiiIcons.eyeSlash,
                      size: 15,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: scheme.primary,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            formatPrivateAmount(
              '${balance >= 0 ? '' : '−'}${formatAmount(balance.abs())} $currency',
              hidden: settings.amountsHidden,
              currency: currency,
            ),
            style: tabularAmountStyle(
              TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.w600,
                letterSpacing: -1.4,
                color: settings.amountsHidden || balance >= 0
                    ? scheme.onSurface
                    : expenseCol,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: <Widget>[
              Expanded(
                child: _EditorialStatPill(
                  label: l10n.homeNextPaydayLabel,
                  value: l10n.commonDaysShort(daysLeft),
                ),
              ),
              if (hasPrevCycleData) ...<Widget>[
                const SizedBox(width: 10),
                Expanded(
                  child: _EditorialStatPill(
                    label: l10n.homeVsLastMonth,
                    value: formatPrivateAmount(
                      '${diffVsPrev >= 0 ? '+' : '−'}${formatAmount(diffVsPrev.abs())} $currency',
                      hidden: settings.amountsHidden,
                      currency: currency,
                    ),
                    valueColor: settings.amountsHidden
                        ? scheme.onSurface
                        : (diffVsPrev >= 0 ? incomeCol : expenseCol),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              Icon(PixiiIcons.arrowDownLeft, size: 14, color: incomeCol),
              const SizedBox(width: 4),
              Text(
                formatPrivateAmount(
                  '+${formatAmount(income)} $currency',
                  hidden: settings.amountsHidden,
                  currency: currency,
                ),
                style: tabularAmountStyle(
                  TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: incomeCol,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Icon(PixiiIcons.arrowUpRight, size: 14, color: expenseCol),
              const SizedBox(width: 4),
              Text(
                formatPrivateAmount(
                  '−${formatAmount(expense)} $currency',
                  hidden: settings.amountsHidden,
                  currency: currency,
                ),
                style: tabularAmountStyle(
                  TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: expenseCol,
                  ),
                ),
              ),
            ],
          ),
          if (upcoming > 0) ...<Widget>[
            const SizedBox(height: 10),
            Row(
              children: <Widget>[
                Icon(
                  PixiiIcons.repeat,
                  size: 14,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    l10n.recurringUpcoming(
                      formatPrivateAmount(
                        '−${formatAmount(upcoming)} $currency',
                        hidden: settings.amountsHidden,
                        currency: currency,
                      ),
                    ),
                    style: TextStyle(
                      fontSize: 13,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _EditorialStatPill extends StatelessWidget {
  const _EditorialStatPill({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: tabularAmountStyle(
              TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: valueColor ?? scheme.onSurface,
              ),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 11.5, color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
