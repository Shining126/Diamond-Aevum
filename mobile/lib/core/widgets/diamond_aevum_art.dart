import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Shared vector geometry of the Diamond-Aevum emblem, in the 512-unit space of
/// `assets/icon/diamond_aevum_icon.svg`.
///
/// The static logo, the 3D welcome icon, the first-launch intro, and the wizard
/// progress bar all draw from here, so the emblem stays identical everywhere.
class DiamondAevumArt {
  DiamondAevumArt._();

  static const Offset flowerCenter = Offset(256, 256);
  static const Offset diamondCenter = Offset(256, 196);
  static const Offset leafRoot = Offset(256, 414);
  static const double diamondScale = 3.55;

  static const Color stemColor = Color(0xFF065F46);
  static const Color leftLeafColor = Color(0xFF059669);
  static const Color rightLeafColor = Color(0xFF10B981);

  /// Quadrant order: top, right, bottom, left.
  static const int top = 0;

  /// Green quadrants with the amber hero on top.
  static const List<List<Color>> bloom = <List<Color>>[
    <Color>[Color(0xFFFCD34D), Color(0xFFF59E0B), Color(0xFFD97706)],
    <Color>[Color(0xFF34D399), Color(0xFF1DB581), Color(0xFF059669)],
    <Color>[Color(0xFF10B981), Color(0xFF0A996C), Color(0xFF047857)],
    <Color>[Color(0xFF6EE7B7), Color(0xFF3FD09C), Color(0xFF10B981)],
  ];

  /// Original platinum, slate, and titanium quadrants with the amber hero.
  static const List<List<Color>> crystal = <List<Color>>[
    <Color>[Color(0xFFFCD34D), Color(0xFFF59E0B), Color(0xFFD97706)],
    <Color>[Color(0xFFDCE4EE), Color(0xFFC3CEDC), Color(0xFFA8B5C6)],
    <Color>[Color(0xFFB8C4D4), Color(0xFF9AA8BC), Color(0xFF8090A6)],
    <Color>[Color(0xFFCBD5E1), Color(0xFFADB9C8), Color(0xFF94A3B8)],
  ];

  static final List<RRect> _quadrants = <RRect>[
    RRect.fromLTRBAndCorners(28, 28, 52.2, 52.2,
        topLeft: const Radius.circular(6.8),
        topRight: Radius.circular(2.4),
        bottomRight: Radius.circular(1.8),
        bottomLeft: Radius.circular(2.4)),
    RRect.fromLTRBAndCorners(55.8, 28, 80, 52.2,
        topLeft: const Radius.circular(2.4),
        topRight: Radius.circular(6.8),
        bottomRight: Radius.circular(2.4),
        bottomLeft: Radius.circular(1.8)),
    RRect.fromLTRBAndCorners(55.8, 55.8, 80, 80,
        topLeft: const Radius.circular(1.8),
        topRight: Radius.circular(2.4),
        bottomRight: Radius.circular(6.8),
        bottomLeft: Radius.circular(2.4)),
    RRect.fromLTRBAndCorners(28, 55.8, 52.2, 80,
        topLeft: const Radius.circular(2.4),
        topRight: Radius.circular(1.8),
        bottomRight: Radius.circular(2.4),
        bottomLeft: Radius.circular(6.8)),
  ];

  static RRect quadrant(int index) => _quadrants[index];

  static List<Color> mix(List<Color> a, List<Color> b, double t) => <Color>[
        for (int i = 0; i < a.length; i++) Color.lerp(a[i], b[i], t)!,
      ];

  /// Enters the 108-unit diamond grid centered on [center]; the caller must
  /// save and restore the canvas.
  static void enterDiamond(Canvas canvas, Offset center, double scale) {
    canvas.translate(center.dx, center.dy);
    canvas.rotate(math.pi / 4);
    canvas.scale(scale);
    canvas.translate(-54, -54);
  }

  static void paintQuadrant(
    Canvas canvas,
    int index,
    List<Color> colors, {
    double scale = 1,
  }) {
    if (scale <= 0) return;
    final RRect shape = _quadrants[index];
    canvas.save();
    if (scale != 1) {
      canvas.translate(shape.center.dx, shape.center.dy);
      canvas.scale(scale);
      canvas.translate(-shape.center.dx, -shape.center.dy);
    }
    canvas.drawRRect(
      shape,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
          stops: const <double>[0.0, 0.48, 1.0],
        ).createShader(shape.outerRect),
    );
    canvas.restore();
  }

  static void paintStem(
    Canvas canvas, {
    double from = 436,
    double to = 300,
    Color color = stemColor,
  }) {
    if (from - to < 0.5) return;
    canvas.drawLine(
      Offset(256, to),
      Offset(256, from),
      Paint()
        ..color = color
        ..strokeWidth = 22
        ..strokeCap = StrokeCap.round,
    );
  }

  /// Outline of the left ([side] = -1) or right ([side] = 1) leaf, relative to
  /// [leafRoot].
  static Path leafPath(double side) {
    double x(double offset) => side * offset;
    return Path()
      ..cubicTo(x(60), 2, x(98), -26, x(110), -80)
      ..cubicTo(x(50), -82, x(10), -56, 0, 0)
      ..close();
  }

  /// Paints the left ([side] = -1) or right ([side] = 1) leaf, growing from its root.
  static void paintLeaf(
    Canvas canvas,
    double side, {
    double scale = 1,
    Color? color,
  }) {
    if (scale <= 0) return;
    canvas.save();
    canvas.translate(leafRoot.dx, leafRoot.dy);
    canvas.scale(scale);
    canvas.drawPath(
      leafPath(side),
      Paint()..color = color ?? (side < 0 ? leftLeafColor : rightLeafColor),
    );
    canvas.restore();
  }

  /// Paints the complete emblem in 512-unit space.
  static void paintFlower(Canvas canvas, {Color? tint}) {
    paintStem(canvas, color: tint ?? stemColor);
    paintLeaf(canvas, -1, color: tint);
    paintLeaf(canvas, 1, color: tint);
    canvas.save();
    enterDiamond(canvas, diamondCenter, diamondScale);
    for (int i = 0; i < 4; i++) {
      paintQuadrant(
        canvas,
        i,
        tint == null ? bloom[i] : <Color>[tint, tint, tint],
      );
    }
    canvas.restore();
  }
}
