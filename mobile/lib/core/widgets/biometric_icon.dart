import 'package:material_ui/material_ui.dart';

import '../icons/pixii_icons.dart';

/// Renders a biometric glyph matching the device's actual biometric hardware:
/// - **Face ID** on Face ID-equipped iPhones: custom vector Face ID frame & face glyph
/// - **Touch ID / Fingerprint**: standard fingerprint icon
class BiometricIcon extends StatelessWidget {
  const BiometricIcon({
    super.key,
    required this.biometryType,
    this.size = 24,
    this.color,
  });

  final String biometryType;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final Color effectiveColor = color ?? Theme.of(context).colorScheme.onSurface;
    if (biometryType == 'faceId') {
      return SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _FaceIdGlyphPainter(color: effectiveColor),
        ),
      );
    }
    return Icon(
      PixiiIcons.biometric,
      size: size,
      color: effectiveColor,
    );
  }
}

class _FaceIdGlyphPainter extends CustomPainter {
  const _FaceIdGlyphPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double stroke = (w * 0.085).clamp(1.4, 2.4);

    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final double m = w * 0.12;
    final double r = w * 0.16;
    final double leg = w * 0.16;

    // Four rounded corner brackets (Face ID frame)
    // Top-left
    canvas.drawPath(
      Path()
        ..moveTo(m, m + r + leg)
        ..lineTo(m, m + r)
        ..quadraticBezierTo(m, m, m + r, m)
        ..lineTo(m + r + leg, m),
      paint,
    );
    // Top-right
    canvas.drawPath(
      Path()
        ..moveTo(w - m - r - leg, m)
        ..lineTo(w - m - r, m)
        ..quadraticBezierTo(w - m, m, w - m, m + r)
        ..lineTo(w - m, m + r + leg),
      paint,
    );
    // Bottom-right
    canvas.drawPath(
      Path()
        ..moveTo(w - m, h - m - r - leg)
        ..lineTo(w - m, h - m - r)
        ..quadraticBezierTo(w - m, h - m, w - m - r, h - m)
        ..lineTo(w - m - r - leg, h - m),
      paint,
    );
    // Bottom-left
    canvas.drawPath(
      Path()
        ..moveTo(m + r + leg, h - m)
        ..lineTo(m + r, h - m)
        ..quadraticBezierTo(m, h - m, m, h - m - r)
        ..lineTo(m, h - m - r - leg),
      paint,
    );

    // Eyes (two short vertical strokes)
    final double eyeTop = h * 0.34;
    final double eyeBottom = h * 0.44;
    canvas.drawLine(Offset(w * 0.35, eyeTop), Offset(w * 0.35, eyeBottom), paint);
    canvas.drawLine(Offset(w * 0.65, eyeTop), Offset(w * 0.65, eyeBottom), paint);

    // Nose (soft centered L-curve)
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.50, h * 0.35)
        ..lineTo(w * 0.50, h * 0.54)
        ..quadraticBezierTo(w * 0.50, h * 0.58, w * 0.45, h * 0.58),
      paint,
    );

    // Smile arc
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.35, h * 0.65)
        ..quadraticBezierTo(w * 0.50, h * 0.77, w * 0.65, h * 0.65),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _FaceIdGlyphPainter oldDelegate) =>
      oldDelegate.color != color;
}
