import 'package:material_ui/material_ui.dart';

/// On-device text recognition mark: two lines of text in a viewfinder, crossed
/// by a scan line. Same geometry as `assets/icon/ocr_mark.svg`.
class OcrMark extends StatelessWidget {
  const OcrMark({super.key, this.size = 64});

  final double size;

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: Size.square(size),
        painter: _OcrMarkPainter(Theme.of(context).colorScheme.onSurface),
      );
}

class _OcrMarkPainter extends CustomPainter {
  const _OcrMarkPainter(this.color);

  final Color color;

  static final Path _frame = Path()
    ..moveTo(6, 18)
    ..lineTo(6, 14)
    ..quadraticBezierTo(6, 6, 14, 6)
    ..lineTo(18, 6)
    ..moveTo(46, 6)
    ..lineTo(50, 6)
    ..quadraticBezierTo(58, 6, 58, 14)
    ..lineTo(58, 18)
    ..moveTo(58, 46)
    ..lineTo(58, 50)
    ..quadraticBezierTo(58, 58, 50, 58)
    ..lineTo(46, 58)
    ..moveTo(18, 58)
    ..lineTo(14, 58)
    ..quadraticBezierTo(6, 58, 6, 50)
    ..lineTo(6, 46);

  static final Path _text = Path()
    ..moveTo(19, 20)
    ..lineTo(45, 20)
    ..moveTo(19, 44)
    ..lineTo(37, 44);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 64, size.height / 64);
    final Paint stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas
      ..drawPath(_frame, stroke)
      ..drawPath(_text, stroke)
      ..drawLine(
        const Offset(13, 32),
        const Offset(51, 32),
        stroke..color = const Color(0xFF10B981),
      );
  }

  @override
  bool shouldRepaint(_OcrMarkPainter old) => old.color != color;
}
