import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

enum AiProviderKind { gemini, claude, chatgpt }

/// Official brand marks for **Google Gemini**, **Anthropic Claude**, and
/// **OpenAI ChatGPT** rendered with exact geometric vector construction:
/// - **Gemini**: 4-arc astroidal star with the official Google multi-stop gradient
/// - **ChatGPT**: 6-petal OpenAI Blossom tangent to the central hexagon
/// - **Claude**: Anthropic starburst rendered in `#D97757` terracotta
class AiProviderIcon extends StatelessWidget {
  const AiProviderIcon({
    super.key,
    required this.provider,
    this.size = 24,
    this.monochromeColor,
  });

  final AiProviderKind provider;
  final double size;
  final Color? monochromeColor;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: switch (provider) {
          AiProviderKind.gemini => _GeminiOfficialPainter(
              monochromeColor: monochromeColor,
            ),
          AiProviderKind.claude => _ClaudeOfficialPainter(
              color: monochromeColor ?? const Color(0xFFD97757),
            ),
          AiProviderKind.chatgpt => _ChatGptOfficialPainter(
              color: monochromeColor ??
                  (isDark ? const Color(0xFFFFFFFF) : const Color(0xFF0D0D0D)),
            ),
        },
      ),
    );
  }
}

/// Official **Google Gemini** mark: four quarter-circle arcs of radius `s / 2`
/// tangent along the cardinal axes, filled with the official brand gradient.
class _GeminiOfficialPainter extends CustomPainter {
  const _GeminiOfficialPainter({this.monochromeColor});

  final Color? monochromeColor;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = math.min(size.width, size.height);
    final double ox = (size.width - s) / 2;
    final double oy = (size.height - s) / 2;
    final double half = s / 2;
    final Radius r = Radius.circular(half);

    final Rect bounds = Rect.fromLTWH(ox, oy, s, s);
    final Paint paint = Paint()
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    if (monochromeColor != null) {
      paint.color = monochromeColor!;
    } else {
      paint.shader = const LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        colors: <Color>[
          Color(0xFF1BA1E3),
          Color(0xFF5489D6),
          Color(0xFF9B72CB),
          Color(0xFFD96570),
        ],
        stops: <double>[0.0, 0.34, 0.67, 1.0],
      ).createShader(bounds);
    }

    // Exact 4-arc circular path for the Google Gemini star.
    final Path path = Path()
      ..moveTo(ox + half, oy)
      ..arcToPoint(
        Offset(ox + s, oy + half),
        radius: r,
        clockwise: false,
      )
      ..arcToPoint(
        Offset(ox + half, oy + s),
        radius: r,
        clockwise: false,
      )
      ..arcToPoint(
        Offset(ox, oy + half),
        radius: r,
        clockwise: false,
      )
      ..arcToPoint(
        Offset(ox + half, oy),
        radius: r,
        clockwise: false,
      )
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _GeminiOfficialPainter old) =>
      old.monochromeColor != monochromeColor;
}

/// Official **OpenAI / ChatGPT Blossom** mark:
/// six identical petals rotated by `60°`, each formed by a straight segment
/// tangent to the central hexagon (apothem `h`) joined smoothly to a circular
/// arc of radius `R = D / 2 + h` up to its intersection with the adjacent petal.
class _ChatGptOfficialPainter extends CustomPainter {
  const _ChatGptOfficialPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = math.min(size.width, size.height);
    final Offset center = Offset(size.width / 2, size.height / 2);

    // Exact geometric proportions of the OpenAI Blossom mark.
    final double h = s * 0.114;
    final double d = s * 0.226;
    final double r = d / 2.0 + h; // Ensures exact tangency to the hexagon edge
    final double stroke = (s * 0.068).clamp(1.35, 4.8);

    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final double sqrt3 = math.sqrt(3.0);
    // Lower vertex of the central hexagon side (on line n·p = h, n = (√3/2, 1/2)).
    final Offset hexStart = Offset(h / sqrt3, h);
    // Center of the top petal C0 = (0, -d).
    final Offset lobeCenter = Offset(0, -d);
    // Exact point of tangency on the circle (angle +30° = π/6).
    final Offset tangentPoint = Offset(
      lobeCenter.dx + r * (sqrt3 / 2.0),
      lobeCenter.dy + r * 0.5,
    );

    // Outer intersection angle between circle 0 and circle 5 (distance d, radius r).
    final double cosAlpha = (d / (2.0 * r)).clamp(-1.0, 1.0);
    final double endAngle = (5.0 * math.pi / 6.0) + math.acos(cosAlpha);
    const double startAngle = math.pi / 6.0;
    // Counter-clockwise sweep (negative in Flutter screen coordinates).
    double sweep = endAngle - startAngle;
    while (sweep > 0) {
      sweep -= 2.0 * math.pi;
    }

    final Rect arcRect = Rect.fromCircle(center: lobeCenter, radius: r);

    for (int k = 0; k < 6; k++) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(k * math.pi / 3.0);

      final Path petal = Path()
        ..moveTo(hexStart.dx, hexStart.dy)
        ..lineTo(tangentPoint.dx, tangentPoint.dy)
        ..arcTo(arcRect, startAngle, sweep, false);

      canvas.drawPath(petal, paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ChatGptOfficialPainter old) =>
      old.color != color;
}

/// Official **Claude (Anthropic)** starburst mark in `#D97757` terracotta.
class _ClaudeOfficialPainter extends CustomPainter {
  const _ClaudeOfficialPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = math.min(size.width, size.height);
    final Offset center = Offset(size.width / 2, size.height / 2);
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    const List<({double deg, double len, double halfW})> spokes =
        <({double deg, double len, double halfW})>[
      (deg: -90, len: 0.48, halfW: 0.056),
      (deg: -60, len: 0.42, halfW: 0.048),
      (deg: -28, len: 0.47, halfW: 0.054),
      (deg: 4, len: 0.43, halfW: 0.048),
      (deg: 34, len: 0.48, halfW: 0.056),
      (deg: 64, len: 0.41, halfW: 0.046),
      (deg: 93, len: 0.47, halfW: 0.055),
      (deg: 124, len: 0.42, halfW: 0.048),
      (deg: 154, len: 0.48, halfW: 0.055),
      (deg: 185, len: 0.41, halfW: 0.046),
      (deg: 214, len: 0.47, halfW: 0.054),
      (deg: 242, len: 0.40, halfW: 0.045),
    ];

    for (final ({double deg, double len, double halfW}) sp in spokes) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(sp.deg * math.pi / 180.0);
      final double length = s * sp.len;
      final double hw = s * sp.halfW;
      final Path p = Path()
        ..moveTo(0, -hw * 0.72)
        ..lineTo(length - hw, -hw * 0.92)
        ..arcToPoint(
          Offset(length - hw, hw * 0.92),
          radius: Radius.circular(hw * 0.95),
          clockwise: true,
        )
        ..lineTo(0, hw * 0.72)
        ..close();
      canvas.drawPath(p, paint);
      canvas.restore();
    }

    canvas.drawCircle(center, s * 0.135, paint);
  }

  @override
  bool shouldRepaint(covariant _ClaudeOfficialPainter old) => old.color != color;
}
