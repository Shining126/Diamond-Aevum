import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/services/native_calendar_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/payday_cycle.dart';

/// The days of a month, with a dot for payday, one for events and one for
/// transactions.
class CalendarMonthGrid extends StatelessWidget {
  const CalendarMonthGrid({
    super.key,
    required this.month,
    required this.today,
    required this.selectedDate,
    required this.settings,
    required this.finance,
    required this.onDay,
  });

  final DateTime month;
  final DateTime today;
  final DateTime selectedDate;
  final AppSettingsController settings;
  final FinanceController finance;
  final ValueChanged<DateTime> onDay;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();
    final Color incomeCol = AppTheme.incomeColor(scheme.brightness);

    final int daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final int leadingBlanks = (month.weekday - 1) % 7; // Monday = 0
    final int totalCells = ((leadingBlanks + daysInMonth + 6) ~/ 7) * 7;

    final PaydayCycle cycle = PaydayCycle.forDate(
      selectedDate,
      settings.paydayDay,
    );
    // Localized weekday headers (Mon -> Sun)
    final DateTime mondaySample = DateTime(2026, 1, 5);
    final List<String> weekdayLabels = List<String>.generate(
      7,
      (int i) =>
          DateFormat.E(localeName)
              .format(mondaySample.add(Duration(days: i)))
              .substring(0, 2)
              .toUpperCase(),
    );

    return Column(
      children: <Widget>[
        Row(
          children: weekdayLabels
              .map(
                (String label) => Expanded(
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 8),
        // Static 7-column row grid: avoids GridView MediaQuery padding inheritance on iOS.
        Column(
          mainAxisSize: MainAxisSize.min,
          children: List<Widget>.generate(totalCells ~/ 7, (int row) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: row == (totalCells ~/ 7) - 1 ? 0 : 4,
              ),
              child: Row(
                children: List<Widget>.generate(7, (int col) {
                  final int index = row * 7 + col;
                  final int dayNumber = index - leadingBlanks + 1;
                  if (dayNumber < 1 || dayNumber > daysInMonth) {
                    return const Expanded(child: SizedBox(height: 46));
                  }

                  final DateTime cellDate = DateTime(
                    month.year,
                    month.month,
                    dayNumber,
                  );
                  final bool isSelected = cellDate == selectedDate;
                  final bool isToday = cellDate == today;
                  final bool isPayday = cycle.isPaydayDate(cellDate);
                  final List<DeviceCalendarEvent> cellNative =
                      DeviceCalendarStore.instance.eventsOnDate(
                        cellDate,
                        syncEnabled: settings.calendarSyncEnabled,
                        selectedCalendarIds: settings.selectedCalendarIds,
                      );
                  final bool hasEvents =
                      finance.eventsOnDate(cellDate).isNotEmpty ||
                      cellNative.isNotEmpty;
                  final Color eventDotColor = cellNative.isNotEmpty
                      ? cellNative.first.calendarColor
                      : scheme.primary;
                  final bool hasTx = finance
                      .transactionsOnDate(cellDate)
                      .isNotEmpty;

                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          onDay(cellDate);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 160),
                          height: 46,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? scheme.onSurface
                                : isToday
                                ? scheme.surfaceContainerHigh
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Text(
                                '$dayNumber',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: isSelected || isToday
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: isSelected
                                      ? scheme.surface
                                      : scheme.onSurface,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: <Widget>[
                                  if (isPayday)
                                    Container(
                                      width: 5,
                                      height: 5,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 1,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? scheme.onPrimary
                                            : AppTheme.paydayAmber,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  if (hasEvents)
                                    Container(
                                      width: 5,
                                      height: 5,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 1,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? scheme.onPrimary
                                            : eventDotColor,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  if (hasTx)
                                    Container(
                                      width: 5,
                                      height: 5,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 1,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? scheme.onPrimary
                                            : incomeCol,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            );
          }),
        ),
      ],
    );
  }
}
