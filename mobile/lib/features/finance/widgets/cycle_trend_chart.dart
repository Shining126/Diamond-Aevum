import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/models/finance_models.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/payday_cycle.dart';
import '../../../l10n/app_localizations.dart';

/// Balance at the end of each day of the cycle, up to today or to the last
/// transaction if that is later; the whole cycle once it is over.
List<double> cycleBalances(
  PaydayCycle cycle,
  List<FinanceTransaction> transactions,
  DateTime now,
) {
  int last = math.min(cycle.dayIndex(now), cycle.totalDays - 1);
  for (final FinanceTransaction t in transactions) {
    last = math.max(last, cycle.dayIndex(t.date));
  }
  if (last < 0) return const <double>[];
  final List<double> days = List<double>.filled(last + 1, 0);
  for (final FinanceTransaction t in transactions) {
    days[cycle.dayIndex(t.date)] +=
        t.kind == TransactionKind.income ? t.amount : -t.amount;
  }
  for (int i = 1; i <= last; i++) {
    days[i] += days[i - 1];
  }
  return days;
}

/// Line of what is left, day by day.
class CycleTrendChart extends StatelessWidget {
  const CycleTrendChart({
    super.key,
    required this.cycle,
    required this.transactions,
    required this.now,
  });

  final PaydayCycle cycle;
  final List<FinanceTransaction> transactions;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final DateFormat day =
        DateFormat('d MMM', Localizations.localeOf(context).toLanguageTag());
    final List<double> balances = cycleBalances(cycle, transactions, now);
    final TextStyle label =
        TextStyle(fontSize: 11.5, color: scheme.onSurfaceVariant);
    final double today = cycle.dayIndex(now) / (cycle.totalDays - 1);
    final bool current = cycle.contains(now);

    return Column(
      children: <Widget>[
        ExcludeSemantics(
          child: SizedBox(
            height: 150,
            width: double.infinity,
            child: CustomPaint(
              painter: _TrendPainter(
                balances: balances,
                totalDays: cycle.totalDays,
                color: balances.isNotEmpty && balances.last < 0
                    ? AppTheme.expenseColor(scheme.brightness)
                    : AppTheme.incomeColor(scheme.brightness),
                gridColor: scheme.outlineVariant,
                surface: scheme.surfaceContainerLowest,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: Stack(
            children: <Widget>[
              // The dates give way to "Today" when it is close to them.
              if (!current || today > 0.3)
                Text(day.format(cycle.start), style: label),
              if (!current || today < 0.7)
                Align(
                  alignment: Alignment.topRight,
                  child: Text(day.format(cycle.end), style: label),
                ),
              if (current)
                Align(
                  alignment: Alignment(today * 2 - 1, -1),
                  child: Text(
                    AppLocalizations.of(context).financeTrendToday,
                    style: label.copyWith(
                      color: scheme.onSurface,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TrendPainter extends CustomPainter {
  const _TrendPainter({
    required this.balances,
    required this.totalDays,
    required this.color,
    required this.gridColor,
    required this.surface,
  });

  final List<double> balances;
  final int totalDays;
  final Color color;
  final Color gridColor;
  final Color surface;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint grid = Paint()
      ..color = gridColor
      ..strokeWidth = 0.8;
    for (final double f in <double>[0, 0.5, 1]) {
      canvas.drawLine(
        Offset(0, size.height * f),
        Offset(size.width, size.height * f),
        grid,
      );
    }
    if (balances.isEmpty) return;

    final double low = math.min(0, balances.reduce(math.min));
    final double high = math.max(0, balances.reduce(math.max));
    final double span = high - low == 0 ? 1 : (high - low) * 1.09;
    double y(double value) => size.height * (1 - (value - low) / span);
    final List<Offset> points = <Offset>[
      for (int i = 0; i < balances.length; i++)
        Offset(i / (totalDays - 1) * size.width, y(balances[i])),
    ];
    final double zero = y(0);

    final Path line = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      final Offset a = points[i - 1];
      final Offset b = points[i];
      final double middle = (a.dx + b.dx) / 2;
      line.cubicTo(middle, a.dy, middle, b.dy, b.dx, b.dy);
    }
    final Path area = Path.from(line)
      ..lineTo(points.last.dx, zero)
      ..lineTo(0, zero)
      ..close();
    if (low < 0) {
      canvas.drawLine(
        Offset(0, zero),
        Offset(size.width, zero),
        Paint()
          ..color = color.withValues(alpha: 0.35)
          ..strokeWidth = 1,
      );
    }
    canvas.drawPath(
      area,
      Paint()
        ..shader = ui.Gradient.linear(
          Offset.zero,
          Offset(0, size.height),
          <Color>[
            color.withValues(alpha: 0.24),
            color.withValues(alpha: 0.02),
          ],
        ),
    );
    canvas.drawPath(
      line,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6
        ..strokeCap = StrokeCap.round,
    );
    canvas
      ..drawCircle(points.last, 7, Paint()..color = surface)
      ..drawCircle(points.last, 5, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_TrendPainter old) => true;
}
