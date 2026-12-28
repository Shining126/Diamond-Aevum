import 'package:intl/intl.dart';

/// Core **real payday-cycle** calculation engine for Diamond-Aevum.
///
/// Instead of forcing personal finances into calendar months (`1st → 30th/31st`),
/// computes periods anchored to the user's actual payday (`[paydayDay of Month A]`
/// through the day preceding `[paydayDay of Month B]`), clamping cleanly on shorter
/// months such as February.
class PaydayCycle {
  const PaydayCycle({
    required this.start,
    required this.end,
    required this.paydayDay,
  });

  final DateTime start;
  final DateTime end;
  final int paydayDay;

  static DateTime _clampedDate(int year, int month, int desiredDay) {
    final DateTime firstOfMonth = DateTime(year, month, 1);
    final int lastDay = DateTime(firstOfMonth.year, firstOfMonth.month + 1, 0).day;
    final int safeDay = desiredDay.clamp(1, lastDay);
    return DateTime(firstOfMonth.year, firstOfMonth.month, safeDay);
  }

  static DateTime dateOnly(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

  /// Computes the payday cycle containing [reference], shifted by [monthOffset] cycles.
  factory PaydayCycle.forDate(
    DateTime reference,
    int paydayDay, {
    int monthOffset = 0,
  }) {
    final int safePayday = paydayDay.clamp(1, 31);
    final DateTime ref = dateOnly(reference);
    final DateTime thisMonthPayday = _clampedDate(ref.year, ref.month, safePayday);

    final int baseYear;
    final int baseMonth;
    if (!ref.isBefore(thisMonthPayday)) {
      baseYear = ref.year;
      baseMonth = ref.month + monthOffset;
    } else {
      baseYear = ref.year;
      baseMonth = ref.month - 1 + monthOffset;
    }

    final DateTime start = _clampedDate(baseYear, baseMonth, safePayday);
    final DateTime nextStart = _clampedDate(baseYear, baseMonth + 1, safePayday);
    final DateTime end = nextStart.subtract(const Duration(days: 1));
    return PaydayCycle(start: start, end: end, paydayDay: safePayday);
  }

  bool contains(DateTime date) {
    final DateTime d = dateOnly(date);
    return !d.isBefore(start) && !d.isAfter(end);
  }

  int get totalDays => end.difference(start).inDays + 1;

  /// Days remaining until the next payday (inclusive of [now] when inside the cycle).
  int daysRemainingFrom(DateTime now) {
    final DateTime today = dateOnly(now);
    if (today.isAfter(end)) return 0;
    if (today.isBefore(start)) return totalDays;
    return end.difference(today).inDays + 1;
  }

  bool isPaydayDate(DateTime date) {
    final DateTime d = dateOnly(date);
    final DateTime expected = _clampedDate(d.year, d.month, paydayDay);
    return d.year == expected.year &&
        d.month == expected.month &&
        d.day == expected.day;
  }

  String formatRange(String localeName) {
    final DateFormat fmt = DateFormat('d MMM', localeName);
    final String s = fmt.format(start);
    final String e = fmt.format(end);
    if (start.year != end.year) {
      final DateFormat fmtYear = DateFormat('d MMM yy', localeName);
      return '${fmtYear.format(start)} – ${fmtYear.format(end)}';
    }
    return '$s – $e';
  }
}
