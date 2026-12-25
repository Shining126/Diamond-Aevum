import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Singola fetta del grafico a torta / ciambella di Budget.
@immutable
class DonutSlice {
  const DonutSlice({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final double value;
  final Color color;
}

/// Grafico a torta premium con percentuali disegnate **direttamente sulle fette**
/// (leggibili ad alto contrasto) e riepilogo centrale pulito.
class DonutPieChart extends StatelessWidget {
  const DonutPieChart({
    super.key,
    required this.slices,
    required this.centerTitle,
    required this.centerSubtitle,
    this.size = 242,
    this.strokeWidth = 44,
    this.showPercentagesOnSlices = true,
  });

  final List<DonutSlice> slices;
  final String centerTitle;
  final String centerSubtitle;
  final double size;
  final double strokeWidth;
  final bool showPercentagesOnSlices;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          CustomPaint(
            size: Size.square(size),
            painter: _DonutPiePainter(
              slices: slices,
              strokeWidth: strokeWidth,
              emptyColor: scheme.surfaceContainerHigh,
              showPercentagesOnSlices: showPercentagesOnSlices,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(strokeWidth + 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    centerTitle,
                    maxLines: 1,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.6,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  centerSubtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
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

class _DonutPiePainter extends CustomPainter {
  _DonutPiePainter({
    required this.slices,
    required this.strokeWidth,
    required this.emptyColor,
    required this.showPercentagesOnSlices,
  });

  final List<DonutSlice> slices;
  final double strokeWidth;
  final Color emptyColor;
  final bool showPercentagesOnSlices;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = (math.min(size.width, size.height) - strokeWidth) / 2;
    final Rect rect = Rect.fromCircle(center: center, radius: radius);

    final double total =
        slices.fold<double>(0, (double acc, DonutSlice s) => acc + s.value);

    if (total <= 0) {
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..color = emptyColor,
      );
      return;
    }

    final List<DonutSlice> nonZero =
        slices.where((DonutSlice s) => s.value > 0).toList();
    final double gap = nonZero.length > 1 ? 0.036 : 0.0;
    double startAngle = -math.pi / 2;

    for (final DonutSlice slice in nonZero) {
      final double fraction = slice.value / total;
      final double sweep = fraction * (2 * math.pi);
      final double drawSweep = math.max(0.025, sweep - gap);

      final Paint paint = Paint()
        ..color = slice.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;

      canvas.drawArc(rect, startAngle + gap / 2, drawSweep, false, paint);

      // Percentuale disegnata direttamente sopra la fetta (se >= 7% per evitare sovrapposizioni)
      if (showPercentagesOnSlices && fraction >= 0.07) {
        final double midAngle = startAngle + sweep / 2;
        final Offset labelCenter = Offset(
          center.dx + radius * math.cos(midAngle),
          center.dy + radius * math.sin(midAngle),
        );
        final int pct = (fraction * 100).round();
        final Color fgColor = slice.color.computeLuminance() > 0.62
            ? const Color(0xFF0F172A)
            : Colors.white;

        final TextPainter tp = TextPainter(
          text: TextSpan(
            text: '$pct%',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: fgColor,
              letterSpacing: -0.2,
              shadows: fgColor == Colors.white
                  ? const <Shadow>[
                      Shadow(
                        color: Color(0x55000000),
                        blurRadius: 4,
                        offset: Offset(0, 1),
                      ),
                    ]
                  : null,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();

        tp.paint(
          canvas,
          Offset(
            labelCenter.dx - tp.width / 2,
            labelCenter.dy - tp.height / 2,
          ),
        );
      }

      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPiePainter oldDelegate) {
    return oldDelegate.slices != slices ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.emptyColor != emptyColor ||
        oldDelegate.showPercentagesOnSlices != showPercentagesOnSlices;
  }
}
