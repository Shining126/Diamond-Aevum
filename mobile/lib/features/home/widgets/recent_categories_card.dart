import 'package:intl/intl.dart';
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

/// The three categories used last, with their total in this cycle.
class RecentCategoriesCard extends StatelessWidget {
  const RecentCategoriesCard({
    super.key,
    required this.settings,
    required this.finance,
    required this.now,
    required this.onOpenFinance,
  });

  final AppSettingsController settings;
  final FinanceController finance;
  final DateTime now;
  final VoidCallback onOpenFinance;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();
    final String currency = settings.currencySymbol;
    final Color incomeCol = AppTheme.incomeColor(scheme.brightness);
    final Color expenseCol = AppTheme.expenseColor(scheme.brightness);

    final PaydayCycle cycle = PaydayCycle.forDate(now, settings.paydayDay);
    // The three categories used last, each with its movements in this cycle.
    final Map<String, List<FinanceTransaction>> byCategory =
        <String, List<FinanceTransaction>>{};
    for (final FinanceTransaction t in finance.transactionsInCycle(cycle)) {
      byCategory.putIfAbsent(t.categoryId, () => <FinanceTransaction>[]).add(t);
    }
    final List<List<FinanceTransaction>> recentCategories = byCategory.values
        .take(3)
        .toList();

    return AppleGroupedCard(
      tintSoft: recentCategories.isEmpty,
      padding: EdgeInsets.zero,
      child: recentCategories.isEmpty
          ? Padding(
              padding: const EdgeInsets.all(18),
              child: Text(
                l10n.homeNoMovements,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            )
          : Column(
              children: List<Widget>.generate(recentCategories.length, (int i) {
                final List<FinanceTransaction> used = recentCategories[i];
                final FinanceCategory? cat = finance.categoryById(
                  used.first.categoryId,
                );
                final bool isIncome = used.first.kind == TransactionKind.income;
                final double total = used.fold<double>(
                  0,
                  (double acc, FinanceTransaction t) => acc + t.amount,
                );
                return AppleListRow(
                  icon: PixiiIcons.resolveCategory(cat?.iconKey ?? 'other'),
                  iconColor: cat?.color ?? scheme.onSurface,
                  useMonochromeIcon: true,
                  title: cat?.localizedName(l10n) ?? l10n.commonCategory,
                  subtitle: l10n.homeCategoryUsage(
                    used.length,
                    DateFormat.MMMMd(localeName).format(used.first.date),
                  ),
                  trailing: Text(
                    formatPrivateAmount(
                      '${isIncome ? '+' : '−'}${formatAmount(total)} $currency',
                      hidden: settings.amountsHidden,
                      currency: currency,
                    ),
                    style: tabularAmountStyle(
                      TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: isIncome ? incomeCol : expenseCol,
                      ),
                    ),
                  ),
                  showDivider: i < recentCategories.length - 1,
                  onTap: onOpenFinance,
                );
              }),
            ),
    );
  }
}
