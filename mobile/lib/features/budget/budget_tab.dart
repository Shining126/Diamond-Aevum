import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/models/finance_models.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/state/finance_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/payday_cycle.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/period_selector.dart';
import '../../core/widgets/skeleton.dart';
import '../../l10n/app_localizations.dart';
import 'budget_limits_screen.dart';
import 'widgets/category_breakdown_card.dart';
import 'widgets/category_manager_sheet.dart';
import 'widgets/donut_pie_chart.dart';

enum _BudgetChartMode { both, expenses, income }

/// **Chart / Budget** tab providing three interactive donut-chart views:
/// 1. **Both** (Income vs Expenses overview)
/// 2. **Expenses** (Category expense breakdown with on-slice percentages)
/// 3. **Income** (Category income breakdown with on-slice percentages)
class BudgetTab extends StatefulWidget {
  const BudgetTab({
    super.key,
    required this.settings,
    required this.finance,
    required this.cycleOffset,
    required this.onCycleOffsetChanged,
  });

  final AppSettingsController settings;
  final FinanceController finance;
  final int cycleOffset;
  final ValueChanged<int> onCycleOffsetChanged;

  @override
  State<BudgetTab> createState() => _BudgetTabState();
}

class _BudgetTabState extends State<BudgetTab> {
  _BudgetChartMode _mode = _BudgetChartMode.both;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();
    final String currency = widget.settings.currencySymbol;

    final PaydayCycle cycle = PaydayCycle.forDate(
      DateTime.now(),
      widget.settings.paydayDay,
      monthOffset: widget.cycleOffset,
    );

    final double totalIncome = widget.finance.totalIncomeInCycle(cycle);
    final double totalExpense = widget.finance.totalExpenseInCycle(cycle);
    final double net = totalIncome - totalExpense;
    final double savingsRate =
        totalIncome > 0 ? ((net / totalIncome) * 100).clamp(-100, 100) : 0;

    List<MapEntry<String, double>> largestFirst(TransactionKind kind) =>
        widget.finance.totalsByCategoryInCycle(cycle, kind).entries.toList()
          ..sort(
            (MapEntry<String, double> a, MapEntry<String, double> b) =>
                b.value.compareTo(a.value),
          );
    final List<MapEntry<String, double>> sortedExpenses =
        largestFirst(TransactionKind.expense);
    final List<MapEntry<String, double>> sortedIncomes =
        largestFirst(TransactionKind.income);

    final Color incomeCol = AppTheme.incomeColor(scheme.brightness);
    final Color expenseCol = AppTheme.expenseColor(scheme.brightness);

    final List<DonutSlice> bothSlices = <DonutSlice>[
      if (totalIncome > 0)
        DonutSlice(
          label: l10n.commonIncome,
          value: totalIncome,
          color: incomeCol,
        ),
      if (totalExpense > 0)
        DonutSlice(
          label: l10n.commonExpense,
          value: totalExpense,
          color: expenseCol,
        ),
    ];

    List<DonutSlice> buildCategorySlices(
      List<MapEntry<String, double>> entries,
    ) {
      return entries.map((MapEntry<String, double> entry) {
        final FinanceCategory? cat = widget.finance.categoryById(entry.key);
        return DonutSlice(
          label: cat?.localizedName(l10n) ?? l10n.commonCategory,
          value: entry.value,
          color: cat?.color ?? scheme.primary,
        );
      }).toList();
    }

    final List<DonutSlice> activeSlices = switch (_mode) {
      _BudgetChartMode.both => bothSlices,
      _BudgetChartMode.expenses => buildCategorySlices(sortedExpenses),
      _BudgetChartMode.income => buildCategorySlices(sortedIncomes),
    };

    final bool hideAmounts = widget.settings.amountsHidden;
    final String centerTitle = switch (_mode) {
      _BudgetChartMode.both => formatPrivateAmount(
          '${net >= 0 ? '+' : '−'}${net.abs().toStringAsFixed(0)} $currency',
          hidden: hideAmounts,
          currency: currency,
        ),
      _BudgetChartMode.expenses => formatPrivateAmount(
          '${totalExpense.toStringAsFixed(0)} $currency',
          hidden: hideAmounts,
          currency: currency,
        ),
      _BudgetChartMode.income => formatPrivateAmount(
          '${totalIncome.toStringAsFixed(0)} $currency',
          hidden: hideAmounts,
          currency: currency,
        ),
    };

    final String centerSubtitle = switch (_mode) {
      _BudgetChartMode.both => l10n.commonBalance,
      _BudgetChartMode.expenses => l10n.budgetTotalExpenses,
      _BudgetChartMode.income => l10n.budgetTotalIncome,
    };

    final bool awaiting = widget.finance.isAwaitingData;
    Widget breakdown(
      List<MapEntry<String, double>> entries,
      double total,
      String emptyText,
    ) =>
        SkeletonSwap(
          loading: awaiting,
          skeleton: const SkeletonListCard(rows: 2),
          child: CategoryBreakdownCard(
            entries: entries,
            total: total,
            finance: widget.finance,
            currency: currency,
            hideAmounts: hideAmounts,
            emptyText: emptyText,
          ),
        );

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 124),
      children: <Widget>[
        EditorialEyebrow(l10n.financeCycleLabel),
        const SizedBox(height: 4),
        Row(
          children: <Widget>[
            Expanded(
              // Smaller rather than on two lines: `Diagramm` in German.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  l10n.budgetTitle,
                  style: textTheme.headlineMedium?.copyWith(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.9,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            SoftPillButton(
              label: l10n.budgetPageTitle,
              icon: PixiiIcons.budgetGoal,
              filledDark: true,
              onTap: () {
                Navigator.of(context).push<void>(
                  MaterialPageRoute<void>(
                    builder: (_) => BudgetLimitsScreen(
                      settings: widget.settings,
                      finance: widget.finance,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(width: 8),
            SoftPillButton(
              label: l10n.commonCategories,
              icon: PixiiIcons.tag,
              onTap: () => showCategoryManagerSheet(
                context: context,
                finance: widget.finance,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Payday cycle selector
        PeriodSelector(
          label: cycle.formatRange(localeName),
          onMove: (int by) =>
              widget.onCycleOffsetChanged(widget.cycleOffset + by),
        ),
        const SizedBox(height: 14),

        // Three donut-chart modes: Both | Expenses | Income
        AppleSegmentedControl<_BudgetChartMode>(
          values: const <_BudgetChartMode>[
            _BudgetChartMode.both,
            _BudgetChartMode.expenses,
            _BudgetChartMode.income,
          ],
          selected: _mode,
          labelBuilder: (_BudgetChartMode m) => switch (m) {
            _BudgetChartMode.both => l10n.budgetTabBoth,
            _BudgetChartMode.expenses => l10n.budgetTabExpenses,
            _BudgetChartMode.income => l10n.budgetTabIncome,
          },
          onChanged: (_BudgetChartMode m) => setState(() => _mode = m),
        ),
        const SizedBox(height: 14),

        // Donut chart card rendering percentage labels directly on slices
        SkeletonSwap(
          loading: awaiting,
          skeleton: const SkeletonTotalCard(chart: SkeletonChart.donut),
          child: AppleGroupedCard(
            padding: const EdgeInsets.fromLTRB(18, 24, 18, 20),
            child: Column(
              children: <Widget>[
                DonutPieChart(
                  slices: activeSlices,
                  centerTitle: centerTitle,
                  centerSubtitle: centerSubtitle,
                  showPercentagesOnSlices: true,
                ),
                const SizedBox(height: 22),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: _BudgetMetric(
                        label: l10n.budgetTotalIncome,
                        value: formatPrivateAmount(
                          '+${totalIncome.toStringAsFixed(0)} $currency',
                          hidden: hideAmounts,
                          currency: currency,
                        ),
                        color: incomeCol,
                      ),
                    ),
                    Expanded(
                      child: _BudgetMetric(
                        label: l10n.budgetTotalExpenses,
                        value: formatPrivateAmount(
                          '−${totalExpense.toStringAsFixed(0)} $currency',
                          hidden: hideAmounts,
                          currency: currency,
                        ),
                        color: expenseCol,
                      ),
                    ),
                    Expanded(
                      child: _BudgetMetric(
                        label: l10n.budgetSavingsRate,
                        value: hideAmounts ? '••%' : '${savingsRate.round()}%',
                        color: scheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        if (_mode != _BudgetChartMode.expenses) ...<Widget>[
          AppleSectionHeader(title: l10n.budgetDetailIncome),
          breakdown(sortedIncomes, totalIncome, l10n.budgetNoIncomeCycle),
        ],
        if (_mode != _BudgetChartMode.income) ...<Widget>[
          AppleSectionHeader(title: l10n.budgetDetailExpenses),
          breakdown(sortedExpenses, totalExpense, l10n.budgetNoExpensesCycle),
        ],
      ],
    );
  }
}

class _BudgetMetric extends StatelessWidget {
  const _BudgetMetric({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Column(
      children: <Widget>[
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            value,
            style: tabularAmountStyle(
              TextStyle(
                fontSize: 15.5,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 11,
            color: scheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
