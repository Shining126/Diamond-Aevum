import 'dart:math' as math;

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/models/finance_models.dart';
import '../../core/models/finance_view.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/state/finance_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/payday_cycle.dart';
import '../../core/widgets/app_toast.dart';
import '../../core/utils/amount_input_formatter.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/category_tile.dart';
import '../../core/widgets/empty_figures.dart';
import '../../core/widgets/line_figure.dart';
import '../../core/widgets/period_selector.dart';
import '../../core/widgets/skeleton.dart';
import '../../l10n/app_localizations.dart';
import '../recurring/recurring_screen.dart';
import 'widgets/cycle_column_chart.dart';
import 'widgets/cycle_days_grid.dart';
import 'widgets/cycle_trend_chart.dart';
import 'widgets/finance_view_sheet.dart';
import 'widgets/transaction_editor_sheet.dart';

/// **Finance** tab:
/// - Real monthly financial period anchored to the user's payday
/// - Four looks for the period: columns, trend, days or compact ([FinanceView])
/// - Transactions grouped by day, [_FinanceTabState._pageSize] at a time
/// - Full creation, editing, and deletion of income (`+`) and expense (`−`) transactions
class FinanceTab extends StatefulWidget {
  const FinanceTab({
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
  State<FinanceTab> createState() => _FinanceTabState();
}

class _FinanceTabState extends State<FinanceTab> {
  static const int _pageSize = 50;

  int _visibleCount = _pageSize;

  /// Day of the last saved transaction, kept on screen even past the first page.
  DateTime? _revealDay;

  @override
  void didUpdateWidget(FinanceTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.cycleOffset != widget.cycleOffset) _visibleCount = _pageSize;
  }

  /// Opens the editor and then shows the period the transaction was saved in:
  /// a receipt from before the last payday belongs to an earlier one, and would
  /// otherwise look lost.
  Future<void> _openEditor({FinanceTransaction? existing}) async {
    final DateTime? saved = await showTransactionEditorSheet(
      context: context,
      finance: widget.finance,
      settings: existing == null ? widget.settings : null,
      currencySymbol: widget.settings.currencySymbol,
      existing: existing,
    );
    if (saved == null || !mounted) return;
    setState(() => _revealDay = PaydayCycle.dateOnly(saved));
    final int paydayDay = widget.settings.paydayDay;
    final int offset = PaydayCycle.offsetFor(
      saved,
      paydayDay,
      now: DateTime.now(),
    );
    if (offset == widget.cycleOffset) return;
    widget.onCycleOffsetChanged(offset);
    showAppToast(
      context,
      AppLocalizations.of(context).financeSavedInPeriod(
        PaydayCycle.forDate(
          saved,
          paydayDay,
        ).formatRange(Localizations.localeOf(context).toLanguageTag()),
      ),
      icon: PixiiIcons.checkCircle,
      duration: const Duration(milliseconds: 3600),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();

    final PaydayCycle cycle = PaydayCycle.forDate(
      DateTime.now(),
      widget.settings.paydayDay,
      monthOffset: widget.cycleOffset,
    );

    final double totalIncome = widget.finance.totalIncomeInCycle(cycle);
    final double totalExpense = widget.finance.totalExpenseInCycle(cycle);
    final List<FinanceTransaction> transactions = widget.finance
        .transactionsInCycle(cycle);
    final int visibleCount = _visibleCountFor(transactions);
    final bool awaiting = widget.finance.isAwaitingData;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 124),
      children: <Widget>[
        EditorialEyebrow(l10n.financeCycleLabel),
        const SizedBox(height: 4),
        Row(
          children: <Widget>[
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  l10n.financeTitle,
                  style: textTheme.headlineMedium?.copyWith(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.9,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              onPressed: () => showFinanceViewSheet(
                context: context,
                settings: widget.settings,
              ),
              tooltip: l10n.financeViewTitle,
              icon: Icon(financeViewIcon(widget.settings.financeView), size: 17),
              style: IconButton.styleFrom(
                backgroundColor: scheme.surfaceContainerHigh,
                foregroundColor: scheme.onSurface,
                minimumSize: const Size.square(38),
                fixedSize: const Size.square(38),
              ),
            ),
            const SizedBox(width: 4),
            SoftPillButton(
              label: l10n.commonAdd,
              icon: PixiiIcons.add,
              filledDark: true,
              onTap: () => _openEditor(),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Payday Cycle Selector (< 15 Dec – 14 Jan >)
        PeriodSelector(
          label: cycle.formatRange(localeName),
          detail: l10n.settingsPaydayValue(widget.settings.paydayDay),
          onMove: (int by) =>
              widget.onCycleOffsetChanged(widget.cycleOffset + by),
        ),
        const SizedBox(height: 14),

        SkeletonSwap(
          loading: awaiting,
          skeleton: const SkeletonTotalCard(chart: SkeletonChart.columns),
          child: _buildOverview(cycle, transactions, totalIncome, totalExpense),
        ),

        if (widget.cycleOffset == 0) ...<Widget>[
          const SizedBox(height: 12),
          _buildRecurringRow(cycle),
        ],

        AppleSectionHeader(
          title: l10n.financeTransactionsTitle,
          trailing: awaiting
              ? null
              : Text(
                  '${transactions.length}'.padLeft(2, '0'),
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 11.5,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
        ),

        if (awaiting)
          const SkeletonListCard(rows: 4)
        else if (transactions.isEmpty)
          AppleGroupedCard(
            tintSoft: true,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
            child: Column(
              children: <Widget>[
                LineFigureView(
                  figure: const EmptyTillFigure(),
                  ground: scheme.surfaceContainerHigh,
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.commonNoData,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 16),
                SoftPillButton(
                  label: l10n.financeAddTransaction,
                  icon: PixiiIcons.add,
                  filledDark: true,
                  onTap: () => _openEditor(),
                ),
              ],
            ),
          )
        else
          ..._buildDays(transactions, visibleCount),
        if (visibleCount < transactions.length) ...<Widget>[
          const SizedBox(height: 18),
          Center(
            child: SoftPillButton(
              label: l10n.financeShowMore,
              icon: PixiiIcons.chevronDown,
              onTap: () =>
                  setState(() => _visibleCount = visibleCount + _pageSize),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildRecurringRow(PaydayCycle cycle) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final String currency = widget.settings.currencySymbol;
    final double upcoming =
        widget.finance.upcomingExpensesIn(cycle, DateTime.now());
    return AppleGroupedCard(
      padding: EdgeInsets.zero,
      child: AppleListRow(
        icon: PixiiIcons.repeat,
        iconColor: Theme.of(context).colorScheme.onSurface,
        useMonochromeIcon: true,
        title: l10n.recurringTitle,
        subtitle: upcoming <= 0
            ? null
            : l10n.recurringUpcoming(
                formatPrivateAmount(
                  '−${formatAmount(upcoming)} $currency',
                  hidden: widget.settings.amountsHidden,
                  currency: currency,
                ),
              ),
        onTap: () => openRecurringScreen(
          context,
          settings: widget.settings,
          finance: widget.finance,
        ),
      ),
    );
  }

  /// The card on top, in the look chosen by the user.
  Widget _buildOverview(
    PaydayCycle cycle,
    List<FinanceTransaction> transactions,
    double totalIncome,
    double totalExpense,
  ) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String currency = widget.settings.currencySymbol;
    final bool hidden = widget.settings.amountsHidden;
    final Color incomeCol = AppTheme.incomeColor(scheme.brightness);
    final Color expenseCol = AppTheme.expenseColor(scheme.brightness);
    final double net = totalIncome - totalExpense;
    final DateTime now = DateTime.now();

    String money(double value, {bool plus = true}) => formatPrivateAmount(
          '${value < 0 ? '−' : plus ? '+' : ''}'
          '${formatAmount(value.abs())} $currency',
          hidden: hidden,
          currency: currency,
        );
    final String incomeText = money(totalIncome);
    final String expenseText = formatPrivateAmount(
      '−${formatAmount(totalExpense)} $currency',
      hidden: hidden,
      currency: currency,
    );

    Widget amount(String text, {double size = 32, bool negative = false}) =>
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            text,
            style: tabularAmountStyle(
              TextStyle(
                fontSize: size,
                fontWeight: FontWeight.w600,
                letterSpacing: size * -0.034,
                color: negative && !hidden ? expenseCol : scheme.onSurface,
              ),
            ),
          ),
        );

    final Widget badges = Row(
      children: <Widget>[
        Expanded(
          child: _MiniFlowBadge(
            icon: PixiiIcons.arrowDownLeft,
            label: l10n.commonIncome,
            amount: incomeText,
            color: incomeCol,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _MiniFlowBadge(
            icon: PixiiIcons.arrowUpRight,
            label: l10n.commonExpense,
            amount: expenseText,
            color: expenseCol,
          ),
        ),
      ],
    );

    Widget card(List<Widget> children) => AppleGroupedCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children,
          ),
        );

    switch (widget.settings.financeView) {
      case FinanceView.columns:
        return card(<Widget>[
          EditorialEyebrow(l10n.financeChartTitle),
          const SizedBox(height: 6),
          amount(money(net), negative: net < 0),
          const SizedBox(height: 14),
          badges,
          const SizedBox(height: 18),
          CycleColumnChart(
            buckets:
                widget.finance.columnBucketsInCycle(cycle, bucketCount: 5),
            currencySymbol: currency,
            incomeLabel: l10n.commonIncome,
            expenseLabel: l10n.commonExpense,
          ),
        ]);
      case FinanceView.trend:
        final bool current = cycle.contains(now);
        return card(<Widget>[
          EditorialEyebrow(
            current ? l10n.financeTrendLeft : l10n.commonBalance,
          ),
          const SizedBox(height: 6),
          amount(money(net, plus: false), negative: net < 0),
          if (current) ...<Widget>[
            const SizedBox(height: 2),
            Text(
              l10n.financeTrendPayday(cycle.daysRemainingFrom(now)),
              style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant),
            ),
          ],
          const SizedBox(height: 18),
          CycleTrendChart(cycle: cycle, transactions: transactions, now: now),
          const SizedBox(height: 18),
          badges,
        ]);
      case FinanceView.days:
        return card(<Widget>[
          EditorialEyebrow(l10n.financeDaysTitle),
          const SizedBox(height: 6),
          amount(expenseText),
          const SizedBox(height: 16),
          CycleDaysGrid(
            key: ValueKey<DateTime>(cycle.start),
            cycle: cycle,
            transactions: transactions,
            now: now,
            formatExpense: (double v) => formatPrivateAmount(
              '−${formatAmount(v)} $currency',
              hidden: hidden,
              currency: currency,
            ),
          ),
        ]);
      case FinanceView.compact:
        Widget total(String text, Color color) => Text(
              text,
              style: tabularAmountStyle(
                TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            );
        return AppleGroupedCard(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    EditorialEyebrow(l10n.commonBalance),
                    const SizedBox(height: 3),
                    amount(money(net), size: 22, negative: net < 0),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  total(incomeText, incomeCol),
                  const SizedBox(height: 3),
                  total(expenseText, expenseCol),
                ],
              ),
            ],
          ),
        );
    }
  }

  int _visibleCountFor(List<FinanceTransaction> transactions) {
    final DateTime? day = _revealDay;
    final int last = day == null
        ? -1
        : transactions.lastIndexWhere(
            (FinanceTransaction t) => PaydayCycle.dateOnly(t.date) == day,
          );
    // Whole pages, enough to reach the day to reveal.
    final int needed = ((last + _pageSize) ~/ _pageSize) * _pageSize;
    return math.min(transactions.length, math.max(_visibleCount, needed));
  }

  /// One subtitle and one card per day. The year is written only on the days
  /// on either side of a change of year.
  List<Widget> _buildDays(List<FinanceTransaction> transactions, int count) {
    final String localeName = Localizations.localeOf(context).toLanguageTag();
    final List<Widget> out = <Widget>[];
    int start = 0;
    while (start < count) {
      final DateTime day = PaydayCycle.dateOnly(transactions[start].date);
      int end = start + 1;
      while (end < transactions.length &&
          PaydayCycle.dateOnly(transactions[end].date) == day) {
        end++;
      }
      final bool yearChanges =
          (start > 0 && transactions[start - 1].date.year != day.year) ||
          (end < transactions.length &&
              transactions[end].date.year != day.year);
      out.addAll(<Widget>[
        Padding(
          padding: EdgeInsets.fromLTRB(4, start == 0 ? 0 : 18, 4, 8),
          child: Text(
            (yearChanges
                    ? DateFormat.yMMMMd(localeName)
                    : DateFormat.MMMMd(localeName))
                .format(day),
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        _buildDayCard(transactions.sublist(start, math.min(end, count))),
      ]);
      start = end;
    }
    return out;
  }

  Widget _buildDayCard(List<FinanceTransaction> transactions) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String currency = widget.settings.currencySymbol;
    return AppleGroupedCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: List<Widget>.generate(transactions.length, (int i) {
          final FinanceTransaction tx = transactions[i];
          final FinanceCategory? cat = widget.finance.categoryById(
            tx.categoryId,
          );
          final String catLabel =
              cat?.localizedName(l10n) ?? l10n.commonCategory;
          final bool isIncome = tx.kind == TransactionKind.income;
          final Color amountColor = isIncome
              ? AppTheme.incomeColor(scheme.brightness)
              : AppTheme.expenseColor(scheme.brightness);

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              InkWell(
                onTap: () => _openEditor(existing: tx),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 12.5,
                  ),
                  child: Row(
                    children: <Widget>[
                      CategoryTile(iconKey: cat?.iconKey),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              tx.note.isNotEmpty ? tx.note : catLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            if (tx.note.isNotEmpty)
                              Text(
                                catLabel,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        formatPrivateAmount(
                          '${isIncome ? '+' : '−'}${formatAmount(tx.amount)} $currency',
                          hidden: widget.settings.amountsHidden,
                          currency: currency,
                        ),
                        style: tabularAmountStyle(
                          TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            color: amountColor,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () =>
                            widget.finance.deleteTransaction(tx.id),
                        tooltip: l10n.commonDelete,
                        visualDensity: VisualDensity.compact,
                        icon: Icon(
                          PixiiIcons.delete,
                          size: 15,
                          color: scheme.onSurfaceVariant.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (i < transactions.length - 1)
                Padding(
                  padding: const EdgeInsets.only(left: 63),
                  child: Divider(
                    height: 0.8,
                    thickness: 0.8,
                    color: scheme.outlineVariant,
                  ),
                ),
            ],
          );
        }),
      ),
    );
  }
}

class _MiniFlowBadge extends StatelessWidget {
  const _MiniFlowBadge({
    required this.icon,
    required this.label,
    required this.amount,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String amount;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: <Widget>[
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    amount,
                    style: tabularAmountStyle(
                      TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: color,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
