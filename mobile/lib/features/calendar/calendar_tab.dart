import 'package:flutter/services.dart';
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
import '../../l10n/app_localizations.dart';
import 'widgets/calendar_month_grid.dart';
import 'widgets/calendar_year_grid.dart';
import 'widgets/day_events_card.dart';
import 'widgets/day_transactions_card.dart';
import 'widgets/event_editor_sheet.dart';

/// **Calendar** tab:
/// - Clean monthly grid layout, and a year view to reach a distant month
/// - Amber payday indicator on each month's payday
/// - Color-coded indicators for days containing local/native events or transactions
/// - Full CRUD for local and writable synced device calendar events + daily transactions view
class CalendarTab extends StatefulWidget {
  const CalendarTab({
    super.key,
    required this.settings,
    required this.finance,
  });

  final AppSettingsController settings;
  final FinanceController finance;

  @override
  State<CalendarTab> createState() => _CalendarTabState();
}

class _CalendarTabState extends State<CalendarTab> {
  late DateTime _visibleMonth;
  late DateTime _selectedDate;
  bool _yearView = false;

  @override
  void initState() {
    super.initState();
    final DateTime now = PaydayCycle.dateOnly(DateTime.now());
    _selectedDate = now;
    _visibleMonth = DateTime(now.year, now.month, 1);
  }

  void _shiftMonth(int delta) {
    HapticFeedback.selectionClick();
    _showMonth(
      DateTime(_visibleMonth.year, _visibleMonth.month + delta, 1),
    );
  }

  /// A month chosen in the year view: its days are the ones listed below.
  void _openMonth(DateTime month) {
    final DateTime today = PaydayCycle.dateOnly(DateTime.now());
    setState(() {
      _yearView = false;
      if (_selectedDate.year != month.year ||
          _selectedDate.month != month.month) {
        _selectedDate = today.year == month.year && today.month == month.month
            ? today
            : month;
      }
    });
    _showMonth(month);
  }

  void _showMonth(DateTime next) {
    setState(() => _visibleMonth = next);
    if (widget.settings.calendarSyncEnabled &&
        DeviceCalendarStore.instance.hasPermission) {
      DeviceCalendarStore.instance.refresh(
        syncEnabled: true,
        selectedCalendarIds: widget.settings.selectedCalendarIds,
        anchorMonth: next,
      );
    }
  }

  Future<void> _openEventEditor({
    CalendarEvent? existing,
    DeviceCalendarEvent? existingNative,
  }) async {
    final DateTime? saved = await showEventEditorSheet(
      context: context,
      settings: widget.settings,
      finance: widget.finance,
      initialDate: _selectedDate,
      existing: existing,
      existingNative: existingNative,
    );
    if (saved == null || !mounted) return;
    setState(() {
      _selectedDate = saved;
      _visibleMonth = DateTime(saved.year, saved.month, 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: DeviceCalendarStore.instance,
      builder: (BuildContext context, Widget? _) => _buildCalendarBody(context),
    );
  }

  Widget _buildCalendarBody(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();

    final DateTime today = PaydayCycle.dateOnly(DateTime.now());
    final PaydayCycle cycleRef =
        PaydayCycle.forDate(_selectedDate, widget.settings.paydayDay);
    final bool isSelectedPayday = cycleRef.isPaydayDate(_selectedDate);
    final List<FinanceTransaction> dayTx =
        widget.finance.transactionsOnDate(_selectedDate);

    final Color incomeCol = AppTheme.incomeColor(scheme.brightness);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 124),
      children: <Widget>[
        EditorialEyebrow(
          _yearView
              ? '${_visibleMonth.year}'
              : DateFormat.yMMMM(localeName).format(_visibleMonth),
        ),
        const SizedBox(height: 4),
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                l10n.calendarTitle,
                style: textTheme.headlineMedium?.copyWith(
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.9,
                ),
              ),
            ),
            SoftPillButton(
              label: l10n.homeQuickAddEvent,
              icon: PixiiIcons.add,
              filledDark: true,
              onTap: () => _openEventEditor(),
            ),
          ],
        ),
        const SizedBox(height: 16),

        AppleSegmentedControl<bool>(
          values: const <bool>[false, true],
          selected: _yearView,
          labelBuilder: (bool year) =>
              year ? l10n.calendarViewYear : l10n.budgetPeriodMonth,
          onChanged: (bool year) => setState(() => _yearView = year),
        ),
        const SizedBox(height: 14),

        // Calendar grid: a month, or the twelve months of the year
        AppleGroupedCard(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 16),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  IconButton(
                    onPressed: () => _shiftMonth(_yearView ? -12 : -1),
                    icon: Icon(PixiiIcons.chevronLeft, size: 18),
                  ),
                  Expanded(
                    child: Text(
                      _yearView
                          ? '${_visibleMonth.year}'
                          : DateFormat.yMMMM(localeName).format(_visibleMonth),
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => _shiftMonth(_yearView ? 12 : 1),
                    icon: Icon(PixiiIcons.chevronRight, size: 18),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              if (_yearView)
                _buildYear(scheme, today, incomeCol)
              else
                CalendarMonthGrid(
                  month: _visibleMonth,
                  today: today,
                  selectedDate: _selectedDate,
                  settings: widget.settings,
                  finance: widget.finance,
                  onDay: (DateTime day) =>
                      setState(() => _selectedDate = day),
                ),
            ],
          ),
        ),

        if (!_yearView && isSelectedPayday) ...<Widget>[
          const SizedBox(height: 12),
          AppleGroupedCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            child: Row(
              children: <Widget>[
                Icon(PixiiIcons.payday, color: AppTheme.paydayAmber, size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '${l10n.calendarPaydayMarker} · ${DateFormat.yMMMd(localeName).format(_selectedDate)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppTheme.paydayAmber,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],

        if (!_yearView) ...<Widget>[
        // Events for the selected date (local + synchronized device calendars)
        AppleSectionHeader(
          title:
              '${l10n.calendarEventsForDay} · ${DateFormat('d MMM', localeName).format(_selectedDate)}',
        ),
        DayEventsCard(
          settings: widget.settings,
          finance: widget.finance,
          day: _selectedDate,
          visibleMonth: _visibleMonth,
          onEdit: (CalendarEvent event) => _openEventEditor(existing: event),
          onEditNative: (DeviceCalendarEvent event) =>
              _openEventEditor(existingNative: event),
        ),

        // Financial transactions recorded on the selected date
        if (dayTx.isNotEmpty) ...<Widget>[
          AppleSectionHeader(title: l10n.calendarMovementsForDay),
          DayTransactionsCard(
            settings: widget.settings,
            finance: widget.finance,
            transactions: dayTx,
          ),
        ],
        ],
      ],
    );
  }

  Widget _buildYear(ColorScheme scheme, DateTime today, Color incomeCol) =>
      CalendarYearGrid(
        year: _visibleMonth.year,
        today: today,
        selectedMonth: _visibleMonth,
        transactionDays: <DateTime>{
          for (final FinanceTransaction t in widget.finance.transactions)
            if (t.date.year == _visibleMonth.year) PaydayCycle.dateOnly(t.date),
        },
        eventDays: <DateTime>{
          for (final CalendarEvent e in widget.finance.events)
            if (e.date.year == _visibleMonth.year) PaydayCycle.dateOnly(e.date),
        },
        transactionColor: incomeCol,
        eventColor: scheme.primary,
        onMonth: _openMonth,
      );
}
