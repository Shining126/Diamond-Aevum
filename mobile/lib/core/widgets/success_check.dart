import 'dart:ui' show PathMetric;

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Green confirmation: the disc pops in, then the tick draws itself.
class SuccessCheck extends StatelessWidget {
  const SuccessCheck({super.key, this.size = 60});

  final double size;

  @override
  Widget build(BuildContext context) {
    final Brightness brightness = Theme.of(context).brightness;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 650),
      builder: (_, double t, _) => CustomPaint(
        size: Size.square(size),
        painter: _SuccessCheckPainter(
          progress: t,
          color: AppTheme.incomeColor(brightness),
          tick: Theme.of(context).colorScheme.surfaceContainerLowest,
        ),
      ),
    );
  }
}

class _SuccessCheckPainter extends CustomPainter {
  const _SuccessCheckPainter({
    required this.progress,
    required this.color,
    required this.tick,
  });

  final double progress;
  final Color color;
  final Color tick;

  static final PathMetric _tick = (Path()
        ..moveTo(19, 33)
        ..lineTo(28.5, 42)
        ..lineTo(45.5, 23.5))
      .computeMetrics()
      .first;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 64);
    final double pop =
        const Interval(0, 0.6, curve: Curves.easeOutBack).transform(progress);
    final double draw =
        const Interval(0.4, 1, curve: Curves.easeOutCubic).transform(progress);
    canvas.drawCircle(const Offset(32, 32), 30 * pop, Paint()..color = color);
    if (draw <= 0) return;
    canvas.drawPath(
      _tick.extractPath(0, _tick.length * draw),
      Paint()
        ..color = tick
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_SuccessCheckPainter old) =>
      old.progress != progress || old.color != color || old.tick != tick;
}
