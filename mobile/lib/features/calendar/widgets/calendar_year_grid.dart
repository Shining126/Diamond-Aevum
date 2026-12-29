import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// The twelve months of a year, each with a dot per day: the coloured ones
/// have transactions or events. Tapping a month opens it.
class CalendarYearGrid extends StatelessWidget {
  const CalendarYearGrid({
    super.key,
    required this.year,
    required this.today,
    required this.selectedMonth,
    required this.transactionDays,
    required this.eventDays,
    required this.transactionColor,
    required this.eventColor,
    required this.onMonth,
  });

  final int year;
  final DateTime today;
  final DateTime selectedMonth;

  /// Dates without time.
  final Set<DateTime> transactionDays;
  final Set<DateTime> eventDays;
  final Color transactionColor;
  final Color eventColor;
  final ValueChanged<DateTime> onMonth;

  @override
  Widget build(BuildContext context) {
    final String locale = Localizations.localeOf(context).toLanguageTag();
    final ColorScheme scheme = Theme.of(context).colorScheme;

    Widget cell(DateTime month) {
      final bool isCurrent =
          month.year == today.year && month.month == today.month;
      final bool isSelected = month == selectedMonth;
      final String name = DateFormat('LLL', locale).format(month);
      return Expanded(
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: Semantics(
            button: true,
            selected: isSelected,
            label: DateFormat.yMMMM(locale).format(month),
            excludeSemantics: true,
            child: Material(
              color: isSelected
                  ? scheme.surfaceContainerHigh
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(14),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                key: ValueKey<String>('month-${month.year}-${month.month}'),
                onTap: () {
                  HapticFeedback.selectionClick();
                  onMonth(month);
                },
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 9, 10, 11),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        name[0].toUpperCase() + name.substring(1),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight:
                              isCurrent ? FontWeight.w800 : FontWeight.w600,
                          color: scheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 7),
                      SizedBox(
                        height: 62,
                        width: double.infinity,
                        child: CustomPaint(
                          painter: _DaysPainter(
                            month: month,
                            today: today,
                            transactionDays: transactionDays,
                            eventDays: eventDays,
                            transactionColor: transactionColor,
                            eventColor: eventColor,
                            emptyColor:
                                scheme.onSurfaceVariant.withValues(alpha: 0.38),
                            todayColor: scheme.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Column(
      children: <Widget>[
        for (int row = 0; row < 4; row++)
          Row(
            children: <Widget>[
              for (int col = 1; col <= 3; col++)
                cell(DateTime(year, row * 3 + col)),
            ],
          ),
      ],
    );
  }
}

class _DaysPainter extends CustomPainter {
  const _DaysPainter({
    required this.month,
    required this.today,
    required this.transactionDays,
    required this.eventDays,
    required this.transactionColor,
    required this.eventColor,
    required this.emptyColor,
    required this.todayColor,
  });

  final DateTime month;
  final DateTime today;
  final Set<DateTime> transactionDays;
  final Set<DateTime> eventDays;
  final Color transactionColor;
  final Color eventColor;
  final Color emptyColor;
  final Color todayColor;

  @override
  void paint(Canvas canvas, Size size) {
    // Seven columns from Monday and up to six weeks, as in the month view.
    final double dx = size.width / 7;
    final double dy = size.height / 6;
    final int days = DateTime(month.year, month.month + 1, 0).day;
    final Paint paint = Paint();
    for (int d = 1; d <= days; d++) {
      final DateTime date = DateTime(month.year, month.month, d);
      final int index = month.weekday - 1 + d - 1;
      final Offset center =
          Offset((index % 7 + 0.5) * dx, (index ~/ 7 + 0.5) * dy);
      final bool hasTx = transactionDays.contains(date);
      final bool hasEvent = eventDays.contains(date);
      paint
        ..style = PaintingStyle.fill
        ..color = hasTx
            ? transactionColor
            : hasEvent
                ? eventColor
                : emptyColor;
      canvas.drawCircle(center, hasTx || hasEvent ? 2.9 : 1.7, paint);
      if (date == today) {
        paint
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.3
          ..color = todayColor;
        canvas.drawCircle(center, 4.8, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DaysPainter old) => true;
}
