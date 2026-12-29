import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/services/tremble_haptics.dart';
import '../../../core/widgets/diamond_aevum_art.dart';

/// Opening sequence shown once, above the welcome page:
/// 1. the flower grows at the center of the screen;
/// 2. the background darkens, turning the green quadrants to crystal, then all
///    four light up at the same moment, the amber one brightest;
/// 3. they charge up with a tremble that can also be felt, until the diamond
///    releases a circular shockwave that shatters stem and leaves;
/// 4. the camera dives into the amber quadrant;
/// 5. a diamond-shaped opening reveals the welcome page underneath.
///
/// Tapping anywhere skips it.
class FirstLaunchIntro extends StatefulWidget {
  const FirstLaunchIntro({super.key, required this.onFinished});

  static const Duration duration = Duration(milliseconds: 7650);

  final VoidCallback onFinished;

  /// Plays the sequence above the current page, for testing (debug mode).
  static Future<void> preview(BuildContext context) {
    return Navigator.of(context, rootNavigator: true).push<void>(
      PageRouteBuilder<void>(
        opaque: false,
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
        pageBuilder: (BuildContext routeContext, _, _) => FirstLaunchIntro(
          onFinished: () {
            final ModalRoute<void>? route = ModalRoute.of(routeContext);
            if (route?.isActive ?? false) {
              Navigator.of(routeContext).removeRoute(route!);
            }
          },
        ),
      ),
    );
  }

  @override
  State<FirstLaunchIntro> createState() => _FirstLaunchIntroState();
}

class _FirstLaunchIntroState extends State<FirstLaunchIntro>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _skipping = false;
  bool _finished = false;
  int _nextCue = 0;

  /// Vibration cues, on the painter's timeline.
  static final List<(double, Future<void> Function())> _haptics =
      <(double, Future<void> Function())>[
    (_IntroPainter.lightStart, HapticFeedback.mediumImpact),
    // The tremble before the blast: faster and faster, stronger and stronger.
    for (final (int i, double t) in _IntroPainter.trembleCues.indexed)
      (
        t,
        () => TrembleHaptics.pulse(
              i / (_IntroPainter.trembleCues.length - 1),
            ),
      ),
    (_IntroPainter.blastStart, HapticFeedback.heavyImpact),
    (_IntroPainter.diveStart, HapticFeedback.mediumImpact),
    (_IntroPainter.revealStart, HapticFeedback.lightImpact),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: FirstLaunchIntro.duration,
    )
      ..addListener(_playHaptics)
      ..addStatusListener((AnimationStatus status) {
        if (status == AnimationStatus.completed) _finish();
      })
      ..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _playHaptics() {
    while (_nextCue < _haptics.length &&
        _controller.value * _IntroPainter.total >= _haptics[_nextCue].$1) {
      if (!_skipping) _haptics[_nextCue].$2();
      _nextCue++;
    }
  }

  void _finish() {
    if (_finished) return;
    _finished = true;
    widget.onFinished();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      excludeFromSemantics: true,
      onTap: _skipping ? null : () => setState(() => _skipping = true),
      child: AnimatedOpacity(
        opacity: _skipping ? 0 : 1,
        duration: const Duration(milliseconds: 260),
        onEnd: _finish,
        child: RepaintBoundary(
          child: CustomPaint(
            size: Size.infinite,
            painter: _IntroPainter(
              animation: _controller,
              background: scheme.surface,
              isDark: scheme.brightness == Brightness.dark,
            ),
          ),
        ),
      ),
    );
  }
}

class _IntroPainter extends CustomPainter {
  _IntroPainter({
    required this.animation,
    required this.background,
    required this.isDark,
  }) : super(repaint: animation);

  final Animation<double> animation;
  final Color background;
  final bool isDark;

  // Timeline, in units of its own: [FirstLaunchIntro.duration] sets the pace.
  static const double total = 10.2;
  static const double _nightStart = 2.3;
  static const double _nightEnd = 3.1;
  static const double lightStart = 3.3;
  static const double _allLit = 4.2;
  static const double _trembleStart = 4.7;
  static const List<double> trembleCues = <double>[
    4.8, 5.08, 5.33, 5.55, 5.74, 5.9, 6.04, 6.17, 6.29, 6.4, 6.5, 6.6, //
  ];
  static const double blastStart = 6.7;
  static const double _blastEnd = 7.9;
  static const double _calmAgain = 7.6;
  static const double diveStart = 7.8;
  static const double _diveEnd = 9.1;
  static const double revealStart = 9.3;

  static const double _maxReach = 900;
  static const Color _night = Color(0xFF0B1220);
  static const Color _stemOnDark = Color(0xFF10B981);
  static const Color _amber = Color(0xFFF59E0B);

  double _phase(double begin, double end, [Curve curve = Curves.linear]) =>
      curve.transform(((_now - begin) / (end - begin)).clamp(0.0, 1.0));

  double get _now => animation.value * total;

  /// Glow of the lit quadrants: it comes with the light, swells to its peak,
  /// holds until the blast, then fades.
  double get _charge =>
      (0.45 * _phase(lightStart, lightStart + 0.6, Curves.easeOut) +
          0.55 * _phase(_allLit, _allLit + 1.3, Curves.easeInOut)) *
      (1 - _phase(blastStart, _calmAgain, Curves.easeOut));

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final Rect screen = Offset.zero & size;
    final Offset center = screen.center;
    final double radius = size.bottomRight(Offset.zero).distance / 2;

    final double reveal =
        _phase(revealStart, total, Curves.easeInOutCubic);
    canvas.save();
    if (reveal > 0) {
      canvas.clipPath(
        Path()
          ..fillType = PathFillType.evenOdd
          ..addRect(screen)
          ..addPath(_diamond(center, reveal * radius * 1.5), Offset.zero),
      );
    }

    canvas.drawRect(
      screen,
      Paint()
        ..color = Color.lerp(
          background,
          _night,
          _phase(_nightStart, _nightEnd, Curves.easeInOut),
        )!,
    );

    final double unit = size.shortestSide * 0.68 / 512;
    final double dive = _phase(diveStart, _diveEnd);
    if (dive < 1) _paintEmblem(canvas, center, unit, radius, dive);
    if (dive > 0) _paintAmberTunnel(canvas, screen, radius, dive);
    canvas.restore();

    if (reveal > 0 && reveal < 1) {
      canvas.drawPath(
        _diamond(center, reveal * radius * 1.5),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5 * (1 - reveal) + 1
          ..color = Colors.white.withValues(alpha: 0.9 * (1 - reveal)),
      );
    }
  }

  Path _diamond(Offset c, double r) => Path()
    ..moveTo(c.dx, c.dy - r)
    ..lineTo(c.dx + r, c.dy)
    ..lineTo(c.dx, c.dy + r)
    ..lineTo(c.dx - r, c.dy)
    ..close();

  void _paintEmblem(
    Canvas canvas,
    Offset center,
    double unit,
    double radius,
    double dive,
  ) {
    const Offset flower = DiamondAevumArt.flowerCenter;
    const Offset diamond = DiamondAevumArt.diamondCenter;
    // Center of the amber quadrant once the diamond stands on its corner.
    final double quadrantSide =
        DiamondAevumArt.quadrant(DiamondAevumArt.top).width *
            DiamondAevumArt.diamondScale;
    final Offset amber = diamond -
        Offset(0, (54 - 40.1) * math.sqrt2 * DiamondAevumArt.diamondScale);

    final Offset focus = Offset.lerp(
      Offset.lerp(flower, diamond, _phase(blastStart, diveStart, Curves.easeInOutCubic)),
      amber,
      const Interval(0, 0.5, curve: Curves.easeInOutCubic).transform(dive),
    )!;
    // Enough zoom for the amber quadrant alone to cover the whole screen.
    final double maxZoom = radius * 2.3 / (quadrantSide * unit);
    // The camera draws back as the diamond charges, then recoils on the blast.
    final double pulse = 1 -
        0.07 * math.sin(math.pi * _phase(_allLit, blastStart + 0.1)) +
        0.10 * math.sin(math.pi * _phase(blastStart, _calmAgain, Curves.easeOut));
    final double zoom = pulse *
        math.exp(math.log(maxZoom) * Curves.easeInCubic.transform(dive));

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(Curves.easeInQuad.transform(dive) * math.pi / 4);
    canvas.scale(unit * zoom);
    canvas.translate(-focus.dx, -focus.dy);

    // Slight tremble, growing until the blast sets it free.
    final double tremble = (0.25 + 0.75 * _phase(_trembleStart, blastStart)) *
        _phase(_trembleStart, _trembleStart + 0.4) *
        (1 - _phase(blastStart, blastStart + 0.12));
    if (tremble > 0) {
      canvas.translate(
        9 * tremble * math.sin(_now * 66),
        6 * tremble * math.sin(_now * 53 + 1.3),
      );
    }

    _paintStemAndLeaves(canvas);

    // Halo of the lit diamond, dropped before it gets too large to blur cheaply.
    final double halo = _phase(lightStart, _allLit, Curves.easeOut) *
        (1 - (dive * 2.5).clamp(0, 1));
    if (halo > 0) {
      canvas.drawCircle(
        diamond,
        330,
        Paint()
          ..shader = RadialGradient(
            colors: <Color>[
              const Color(0xFFFDE68A)
                  .withValues(alpha: (0.5 + 0.4 * _charge) * halo),
              _amber.withValues(alpha: (0.16 + 0.24 * _charge) * halo),
              _amber.withValues(alpha: 0),
            ],
            stops: const <double>[0, 0.45, 1],
          ).createShader(Rect.fromCircle(center: diamond, radius: 330)),
      );
    }

    final double night =
        _phase(_nightStart, _nightEnd, Curves.easeInOut);
    final double charge = _charge;
    canvas.save();
    DiamondAevumArt.enterDiamond(canvas, diamond, DiamondAevumArt.diamondScale);
    // Amber last, so that its glow spreads over the other three.
    for (final int i in const <int>[1, 2, 3, DiamondAevumArt.top]) {
      final bool isAmber = i == DiamondAevumArt.top;
      final double lit =
          _phase(lightStart, lightStart + 0.5, Curves.easeOut);
      final double flash = math.sin(
        math.pi * _phase(lightStart, lightStart + 0.9),
      );
      final List<Color> base = DiamondAevumArt.mix(
        DiamondAevumArt.bloom[i],
        DiamondAevumArt.crystal[i],
        // The green turns to crystal together with the background, so that
        // lighting up later is only a matter of brightness.
        night,
      );
      final double dim = 0.6 * night * (1 - lit);
      final List<Color> colors = <Color>[
        for (final Color color in base)
          Color.lerp(
            // Amber charges towards a vivid gold: white would wash it out.
            Color.lerp(
              Color.lerp(color, _night, dim),
              const Color(0xFFFFC52E),
              isAmber ? 0.8 * charge : 0,
            ),
            Colors.white,
            ((isAmber ? 0.3 : 0.65) * flash +
                    0.12 * lit * (1 - dive) +
                    (isAmber ? 0.12 : 0.8) * charge)
                .clamp(0, 1),
          )!,
      ];
      if (flash > 0.01) {
        canvas.drawRRect(
          DiamondAevumArt.quadrant(i),
          Paint()
            ..color = base.first.withValues(alpha: 0.9 * flash)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
        );
      }
      // While charging they all glow, the amber one much wider and stronger.
      if (charge > 0.01 && dive < 0.4) {
        final RRect shape = DiamondAevumArt.quadrant(i);
        canvas.drawRRect(
          isAmber ? shape.inflate(9 * charge) : shape,
          Paint()
            ..color = (isAmber ? const Color(0xFFFFB020) : Colors.white)
                .withValues(alpha: (isAmber ? 1 : 0.8) * charge)
            ..maskFilter =
                MaskFilter.blur(BlurStyle.normal, isAmber ? 15 : 7),
        );
      }
      DiamondAevumArt.paintQuadrant(
        canvas,
        i,
        colors,
        scale: _phase(0.9 + i * 0.13, 1.45 + i * 0.13, Curves.easeOutBack),
      );
    }
    canvas.restore();

    _paintBlast(canvas);
    canvas.restore();
  }

  /// Grows during the opening, then vanishes wherever the shockwave has passed.
  void _paintStemAndLeaves(Canvas canvas) {
    final double reach = _waveReach;
    if (reach > 300) return;
    canvas.save();
    if (reach > 0) {
      canvas.clipPath(
        Path()
          ..fillType = PathFillType.evenOdd
          ..addRect(const Rect.fromLTRB(-512, -512, 1024, 1024))
          ..addOval(
            Rect.fromCircle(
              center: DiamondAevumArt.diamondCenter,
              radius: reach,
            ),
          ),
      );
    }
    DiamondAevumArt.paintStem(
      canvas,
      to: 436 - 136 * _phase(0.2, 0.95, Curves.easeOutCubic),
      color: Color.lerp(
        isDark ? _stemOnDark : DiamondAevumArt.stemColor,
        _stemOnDark,
        _phase(_nightStart, _nightEnd),
      )!,
    );
    for (final double side in const <double>[-1, 1]) {
      final double delay = side < 0 ? 0 : 0.14;
      DiamondAevumArt.paintLeaf(
        canvas,
        side,
        scale: _phase(0.6 + delay, 1.25 + delay, Curves.easeOutBack),
      );
    }
    canvas.restore();
  }

  /// Distance, in emblem units, the shockwave has covered from the diamond.
  double get _waveReach =>
      _maxReach * _phase(blastStart, _blastEnd, Curves.easeOutCubic);

  /// Moment the shockwave reaches a point at [distance] from the diamond.
  static double _hitTime(double distance) =>
      blastStart +
      (_blastEnd - blastStart) *
          (1 - math.pow(1 - distance / _maxReach, 1 / 3).toDouble());

  /// Pieces covering the stem and leaves: origin, color, and random seed.
  static final List<(Offset, Color, double)> _shards = () {
    final math.Random random = math.Random(7);
    final List<(Offset, Color, double)> shards = <(Offset, Color, double)>[];
    for (double y = 300; y <= 440; y += 8) {
      for (final double x in const <double>[250, 262]) {
        shards.add((Offset(x, y), _stemOnDark, random.nextDouble()));
      }
    }
    for (final double side in const <double>[-1, 1]) {
      final Path leaf = DiamondAevumArt.leafPath(side);
      final Color color = side < 0
          ? DiamondAevumArt.leftLeafColor
          : DiamondAevumArt.rightLeafColor;
      for (double x = 4; x < 112; x += 11) {
        for (double y = -84; y < 4; y += 11) {
          final Offset point = Offset(side * x, y);
          if (leaf.contains(point)) {
            shards.add(
              (DiamondAevumArt.leafRoot + point, color, random.nextDouble()),
            );
          }
        }
      }
    }
    return shards;
  }();

  /// Shockwave released by the lit diamond, shattering stem and leaves.
  void _paintBlast(Canvas canvas) {
    const Offset origin = DiamondAevumArt.diamondCenter;
    final double wave = _phase(blastStart, _blastEnd);
    if (wave <= 0) return;

    for (final (Offset start, Color color, double seed) in _shards) {
      final Offset away = start - origin;
      final double hit = _hitTime(away.distance);
      final double age = ((_now - hit) / 1.1).clamp(0.0, 1.0);
      if (age <= 0 || age >= 1) continue;
      final double angle = away.direction + (seed - 0.5) * 0.9;
      final double travel =
          (130 + 260 * seed) * Curves.easeOutCubic.transform(age);
      final Offset at = start +
          Offset.fromDirection(angle, travel) +
          Offset(0, 70 * age * age);
      final double r = (6 + 5 * seed) * (1 - 0.7 * age);
      canvas.save();
      canvas.translate(at.dx, at.dy);
      canvas.rotate(math.pi / 4 + (seed - 0.5) * 14 * age);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCircle(center: Offset.zero, radius: r),
          Radius.circular(r * 0.3),
        ),
        Paint()
          ..color = Color.lerp(Colors.white, color, (age * 5).clamp(0, 1))!
              .withValues(alpha: 1 - age * age),
      );
      canvas.restore();
    }

    if (wave >= 1) return;
    for (final (double scale, double width, Color color)
        in const <(double, double, Color)>[
      (1, 16, Color(0xFFFDE68A)),
      (0.97, 5, Color(0xFFFFFFFF)),
      (0.72, 4, _amber),
    ]) {
      canvas.drawCircle(
        origin,
        _waveReach * scale,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = width * (1 - 0.6 * wave)
          ..color = color.withValues(alpha: 0.95 * (1 - wave)),
      );
    }
  }

  void _paintAmberTunnel(
    Canvas canvas,
    Rect screen,
    double radius,
    double dive,
  ) {
    final Offset center = screen.center;

    // Light streaks rushing past during the approach.
    final double rush = math.sin(math.pi * dive);
    for (int i = 0; i < 26; i++) {
      final double angle = i * 2.399963;
      final double travel = (i * 0.37 + dive * 2.2) % 1;
      final double start = radius * (0.25 + travel * 0.9);
      canvas.drawLine(
        center + Offset.fromDirection(angle, start),
        center + Offset.fromDirection(angle, start + radius * 0.16 * travel),
        Paint()
          ..strokeWidth = 1 + 2 * travel
          ..strokeCap = StrokeCap.round
          ..color =
              const Color(0xFFFEF3C7).withValues(alpha: 0.55 * rush * travel),
      );
    }

    final double inside = const Interval(0.8, 1).transform(dive);
    if (inside <= 0) return;
    canvas.drawRect(
      screen,
      Paint()
        ..shader = RadialGradient(
          radius: 0.9,
          colors: <Color>[
            const Color(0xFFFEF3C7).withValues(alpha: inside),
            const Color(0xFFFBBF24).withValues(alpha: inside),
            const Color(0xFFD97706).withValues(alpha: inside),
          ],
          stops: const <double>[0, 0.4, 1],
        ).createShader(screen),
    );

    // Nested diamonds flying toward the viewer.
    final double flight = _phase(8.7, total);
    for (int i = 0; i < 6; i++) {
      final double depth = (i / 6 + flight * 1.4) % 1;
      canvas.drawPath(
        _diamond(center, radius * 1.5 * depth * depth),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2 + 16 * depth
          ..color = Colors.white
              .withValues(alpha: 0.42 * inside * math.sin(math.pi * depth)),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _IntroPainter oldDelegate) =>
      oldDelegate.background != background || oldDelegate.isDark != isDark;
}
