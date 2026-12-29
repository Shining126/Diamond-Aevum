import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/models/finance_models.dart';
import '../../core/services/native_calendar_service.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/state/finance_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/payday_cycle.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/diamond_aevum_logo.dart';
import '../../core/widgets/user_avatar.dart';
import '../../l10n/app_localizations.dart';

/// Central **Home** tab:
/// high-contrast editorial hub displaying active cycle availability, payday
/// countdown, previous-cycle balance comparison (shown exclusively when prior
/// cycle transactions exist), today's synced agenda, and recent transactions.
class HomeTab extends StatelessWidget {
  const HomeTab({
    super.key,
    required this.settings,
    required this.finance,
    required this.onNavigateToTab,
  });

  final AppSettingsController settings;
  final FinanceController finance;
  final ValueChanged<int> onNavigateToTab;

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

    // Previous payday cycle delta: displayed only when transactions exist in the prior cycle.
    final PaydayCycle prevCycle =
        PaydayCycle.forDate(now, settings.paydayDay, monthOffset: -1);
    final List<FinanceTransaction> prevCycleTransactions =
        finance.transactionsInCycle(prevCycle);
    final bool hasPrevCycleData = prevCycleTransactions.isNotEmpty;
    final double prevBalance = hasPrevCycleData
        ? finance.totalIncomeInCycle(prevCycle) -
            finance.totalExpenseInCycle(prevCycle)
        : 0;
    final double diffVsPrev = balance - prevBalance;

    final List<CalendarEvent> todayEvents = finance.eventsOnDate(now);
    // The three categories used last, each with its movements in this cycle.
    final Map<String, List<FinanceTransaction>> byCategory =
        <String, List<FinanceTransaction>>{};
    for (final FinanceTransaction t in cycleTransactions) {
      byCategory.putIfAbsent(t.categoryId, () => <FinanceTransaction>[]).add(t);
    }
    final List<List<FinanceTransaction>> recentCategories =
        byCategory.values.take(3).toList();

    final Color incomeCol = AppTheme.incomeColor(scheme.brightness);
    final Color expenseCol = AppTheme.expenseColor(scheme.brightness);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 124),
      children: <Widget>[
        // Top editorial bar: app emblem on the left and user avatar on the right.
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
                  child: UserAvatar(settings: settings, size: 36),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 22),

        // Personalized greeting header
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

        // Cycle Availability Hero Card
        AppleGroupedCard(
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
                  '${balance >= 0 ? '' : '−'}${balance.abs().toStringAsFixed(2)} $currency',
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
                          '${diffVsPrev >= 0 ? '+' : '−'}${diffVsPrev.abs().toStringAsFixed(2)} $currency',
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
                      '+${income.toStringAsFixed(2)} $currency',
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
                      '−${expense.toStringAsFixed(2)} $currency',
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
            ],
          ),
        ),

        // Today's Agenda (local events + synchronized device calendars)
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
        AnimatedBuilder(
          animation: DeviceCalendarStore.instance,
          builder: (BuildContext _, Widget? _) {
            final List<DeviceCalendarEvent> todayNative =
                DeviceCalendarStore.instance.eventsOnDate(
              now,
              syncEnabled: settings.calendarSyncEnabled,
              selectedCalendarIds: settings.selectedCalendarIds,
            );
            final Set<String> nativeIds =
                todayNative.map((DeviceCalendarEvent e) => e.eventId).toSet();
            final List<CalendarEvent> filteredLocal = todayEvents
                .where((CalendarEvent e) =>
                    e.externalEventId == null ||
                    !nativeIds.contains(e.externalEventId))
                .toList();
            final bool empty = filteredLocal.isEmpty && todayNative.isEmpty;

            return AppleGroupedCard(
              tintSoft: empty,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              child: empty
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
                      children: <Widget>[
                        ...List<Widget>.generate(todayNative.length, (int i) {
                          final DeviceCalendarEvent nev = todayNative[i];
                          final bool hasMore = i < todayNative.length - 1 ||
                              filteredLocal.isNotEmpty;
                          return Padding(
                            padding: EdgeInsets.only(bottom: hasMore ? 12 : 0),
                            child: InkWell(
                              onTap: () => onNavigateToTab(3),
                              child: Row(
                                children: <Widget>[
                                  Container(
                                    width: 10,
                                    height: 10,
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 4.5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: nev.calendarColor,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 11),
                                  Expanded(
                                    child: Text(
                                      nev.title,
                                      style: TextStyle(
                                        fontSize: 14.5,
                                        fontWeight: FontWeight.w500,
                                        color: scheme.onSurface,
                                      ),
                                    ),
                                  ),
                                  if (nev.timeLabel.isNotEmpty)
                                    Text(
                                      nev.timeLabel,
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
                        ...List<Widget>.generate(filteredLocal.length, (int i) {
                          final CalendarEvent ev = filteredLocal[i];
                          return Padding(
                            padding: EdgeInsets.only(
                              bottom: i == filteredLocal.length - 1 ? 0 : 12,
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
                      ],
                    ),
            );
          },
        ),

        // Categories used last
        AppleSectionHeader(
          title: l10n.homeRecentCategories,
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
                  children:
                      List<Widget>.generate(recentCategories.length, (int i) {
                    final List<FinanceTransaction> used = recentCategories[i];
                    final FinanceCategory? cat =
                        finance.categoryById(used.first.categoryId);
                    final bool isIncome =
                        used.first.kind == TransactionKind.income;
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
                          '${isIncome ? '+' : '−'}${total.toStringAsFixed(2)} $currency',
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
                      onTap: () => onNavigateToTab(0),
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
