import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/models/finance_models.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/state/finance_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/payday_cycle.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/diamond_aevum_logo.dart';
import '../../l10n/app_localizations.dart';
import '../finance/widgets/transaction_editor_sheet.dart';

/// Sezione **Home** (al centro):
/// design editoriale pulito ad alto contrasto con ampio respiro visivo,
/// saldo reale del ciclo stipendio, budget giornaliero, azioni rapide a pillola,
/// agenda di oggi e ultimi movimenti.
class HomeTab extends StatelessWidget {
  const HomeTab({
    super.key,
    required this.settings,
    required this.finance,
    required this.onNavigateToTab,
    required this.onQuickAddEvent,
  });

  final AppSettingsController settings;
  final FinanceController finance;
  final ValueChanged<int> onNavigateToTab;
  final VoidCallback onQuickAddEvent;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();
    final String currency = settings.currencySymbol;

    final DateTime now = DateTime.now();
    final PaydayCycle cycle = PaydayCycle.forDate(now, settings.paydayDay);
    final List<FinanceTransaction> cycleTransactions =
        finance.transactionsInCycle(cycle);
    final double income = finance.totalIncomeInCycle(cycle);
    final double expense = finance.totalExpenseInCycle(cycle);
    final double balance = income - expense;
    final int daysLeft = cycle.daysRemainingFrom(now);

    final List<CalendarEvent> todayEvents = finance.eventsOnDate(now);
    final List<FinanceTransaction> recentTx =
        cycleTransactions.take(4).toList();

    final Color incomeCol = AppTheme.incomeColor(scheme.brightness);
    final Color expenseCol = AppTheme.expenseColor(scheme.brightness);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 124),
      children: <Widget>[
        // Top bar editoriale: solo icona dell'app a sinistra e profilo a destra
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            const DiamondAevumLogo(size: 36, showSurfaceTile: true),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                if (settings.debugMode) ...<Widget>[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.paydayAmber.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Text(
                      'DEBUG',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8,
                        color: AppTheme.paydayAmber,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                GestureDetector(
                  onTap: () => onNavigateToTab(4),
                  child: Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHigh,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      settings.initials,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: scheme.onSurface,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 22),

        // Saluto editoriale pulito
        EditorialEyebrow(DateFormat.MMMMEEEEd(localeName).format(now)),
        const SizedBox(height: 4),
        Text(
          l10n.homeGreeting(settings.displayName),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textTheme.headlineMedium?.copyWith(
            fontSize: 30,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.9,
          ),
        ),
        const SizedBox(height: 18),

        // Hero Card editoriale (pulita, nitida, ad alto contrasto — zero sfondi pastello)
        AppleGroupedCard(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(child: EditorialEyebrow(l10n.homeCycleNet)),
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
                '${balance >= 0 ? '' : '−'}${balance.abs().toStringAsFixed(2)} $currency',
                style: tabularAmountStyle(
                  TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -1.4,
                    color: balance >= 0 ? scheme.onSurface : expenseCol,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: <Widget>[
                  Expanded(
                    child: _EditorialStatPill(
                      label: l10n.homeCycleMovements,
                      value: '${cycleTransactions.length}',
                      indexTag: '01',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _EditorialStatPill(
                      label: l10n.homeNextPaydayLabel,
                      value: l10n.commonDaysShort(daysLeft),
                      indexTag: '02',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: <Widget>[
                  Icon(PixiiIcons.arrowDownLeft, size: 14, color: incomeCol),
                  const SizedBox(width: 4),
                  Text(
                    '+${income.toStringAsFixed(2)} $currency',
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
                    '−${expense.toStringAsFixed(2)} $currency',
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
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Azioni rapide a pillola
        Row(
          children: <Widget>[
            Expanded(
              child: _ActionPillButton(
                icon: PixiiIcons.add,
                label: l10n.homeQuickAddExpense,
                filledDark: true,
                onTap: () => showTransactionEditorSheet(
                  context: context,
                  finance: finance,
                  currencySymbol: currency,
                  initialKind: TransactionKind.expense,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _ActionPillButton(
                icon: PixiiIcons.arrowDownLeft,
                label: l10n.homeQuickAddIncome,
                onTap: () => showTransactionEditorSheet(
                  context: context,
                  finance: finance,
                  currencySymbol: currency,
                  initialKind: TransactionKind.income,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _ActionPillButton(
                icon: PixiiIcons.calendar,
                label: l10n.homeQuickAddEvent,
                onTap: onQuickAddEvent,
              ),
            ),
          ],
        ),

        // Oggi in calendario
        AppleSectionHeader(
          title: l10n.homeTodayAgenda,
          trailing: GestureDetector(
            onTap: () => onNavigateToTab(3),
            child: Text(
              l10n.homeSeeAll,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
        AppleGroupedCard(
          tintSoft: todayEvents.isEmpty,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          child: todayEvents.isEmpty
              ? Row(
                  children: <Widget>[
                    Icon(
                      PixiiIcons.calendar,
                      size: 17,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.homeNoEventsToday,
                        style: TextStyle(
                          fontSize: 14,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                )
              : Column(
                  children: List<Widget>.generate(todayEvents.length, (int i) {
                    final CalendarEvent ev = todayEvents[i];
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: i == todayEvents.length - 1 ? 0 : 12,
                      ),
                      child: InkWell(
                        onTap: () => finance.toggleEvent(ev.id),
                        child: Row(
                          children: <Widget>[
                            Icon(
                              ev.completed
                                  ? PixiiIcons.checkCircle
                                  : PixiiIcons.circle,
                              size: 19,
                              color: ev.completed
                                  ? scheme.onSurface
                                  : scheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: 11),
                            Expanded(
                              child: Text(
                                ev.title,
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w500,
                                  decoration: ev.completed
                                      ? TextDecoration.lineThrough
                                      : null,
                                  color: ev.completed
                                      ? scheme.onSurfaceVariant
                                      : scheme.onSurface,
                                ),
                              ),
                            ),
                            if (ev.timeLabel.isNotEmpty)
                              Text(
                                ev.timeLabel,
                                style: TextStyle(
                                  fontFamily: 'monospace',
                                  fontSize: 11.5,
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
        ),

        // Ultimi movimenti
        AppleSectionHeader(
          title: l10n.homeRecentMovements,
          trailing: GestureDetector(
            onTap: () => onNavigateToTab(0),
            child: Text(
              l10n.homeSeeAll,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
        AppleGroupedCard(
          tintSoft: recentTx.isEmpty,
          padding: EdgeInsets.zero,
          child: recentTx.isEmpty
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
                  children: List<Widget>.generate(recentTx.length, (int i) {
                    final FinanceTransaction tx = recentTx[i];
                    final FinanceCategory? cat =
                        finance.categoryById(tx.categoryId);
                    final String catLabel =
                        cat?.localizedName(l10n) ?? l10n.commonCategory;
                    final bool isIncome = tx.kind == TransactionKind.income;
                    return AppleListRow(
                      icon: PixiiIcons.resolveCategory(cat?.iconKey ?? 'other'),
                      iconColor: cat?.color ?? scheme.onSurface,
                      useMonochromeIcon: true,
                      title: tx.note.isNotEmpty ? tx.note : catLabel,
                      subtitle: DateFormat('d MMM', localeName).format(tx.date),
                      trailing: Text(
                        '${isIncome ? '+' : '−'}${tx.amount.toStringAsFixed(2)} $currency',
                        style: tabularAmountStyle(
                          TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            color: isIncome ? incomeCol : expenseCol,
                          ),
                        ),
                      ),
                      showDivider: i < recentTx.length - 1,
                      onTap: () => showTransactionEditorSheet(
                        context: context,
                        finance: finance,
                        currencySymbol: currency,
                        existing: tx,
                      ),
                    );
                  }),
                ),
        ),
      ],
    );
  }
}

class _EditorialStatPill extends StatelessWidget {
  const _EditorialStatPill({
    required this.label,
    required this.value,
    required this.indexTag,
  });

  final String label;
  final String value;
  final String indexTag;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tabularAmountStyle(
                    TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurface,
                    ),
                  ),
                ),
              ),
              Text(
                indexTag,
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 10.5,
                  color: scheme.onSurfaceVariant.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11.5,
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionPillButton extends StatelessWidget {
  const _ActionPillButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.filledDark = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool filledDark;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool isDark = scheme.brightness == Brightness.dark;
    final Color bg = filledDark
        ? (isDark ? const Color(0xFFF5F5F7) : const Color(0xFF141414))
        : scheme.surfaceContainerHigh;
    final Color fg = filledDark
        ? (isDark ? const Color(0xFF09090B) : const Color(0xFFFFFFFF))
        : scheme.onSurface;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(999),
          boxShadow: filledDark && !isDark
              ? <BoxShadow>[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.14),
                    blurRadius: 14,
                    offset: const Offset(0, 5),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(icon, size: 15, color: fg),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: fg,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
