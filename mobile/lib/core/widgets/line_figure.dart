import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// A sample of an outline in the figure's own space, with its outward normal.
typedef RingPoint = ({double u, double v, double nu, double nv});
typedef Ring = List<RingPoint>;

/// Isometric view of a world with x and y on the ground and z up: x runs down
/// to the right and y down to the left, so what has the largest x + y is the
/// nearest and is painted last.
class LineCamera {
  LineCamera(this.scale, List<(double, double, double)> bounds) {
    final Rect box = _boxOf(<Offset>[
      for (final (double x, double y, double z) in bounds) at(x, y, z),
    ]);
    _origin = size.center(Offset.zero) - box.center;
  }

  /// Space every figure is drawn in, then scaled to the widget.
  static const Size size = Size(400, 320);
  static final double _rise = math.sqrt(0.75);

  final double scale;
  Offset _origin = Offset.zero;

  Offset at(double x, double y, double z) =>
      _origin +
      Offset((x - y) * math.sqrt1_2, (x + y) * math.sqrt1_2 / 2 - z * _rise) *
          scale;

  /// The point of the plane at height [z] that is seen at [screen].
  Offset ground(Offset screen, double z) {
    final Offset p = (screen - _origin) / scale;
    final double across = p.dx, along = (p.dy + z * _rise) * 2;
    return Offset(
      (across + along) * math.sqrt1_2,
      (along - across) * math.sqrt1_2,
    );
  }

  List<Offset> ring(Ring ring, double z) =>
      <Offset>[for (final RingPoint q in ring) at(q.u, q.v, z)];

  static bool facesViewer(RingPoint q) => q.nu + q.nv >= -1e-6;
}

Rect _boxOf(List<Offset> points) => points.fold<Rect>(
      Rect.fromPoints(points.first, points.first),
      (Rect r, Offset p) => r.expandToInclude(Rect.fromPoints(p, p)),
    );

Ring roundedRing(
  double u0,
  double v0,
  double u1,
  double v1,
  double radius, [
  int steps = 5,
]) {
  final double r =
      math.min(radius, math.min((u1 - u0) / 2, (v1 - v0) / 2));
  return <RingPoint>[
    for (final (int corner, double cu, double cv) in <(int, double, double)>[
      (0, u1 - r, v1 - r),
      (1, u0 + r, v1 - r),
      (2, u0 + r, v0 + r),
      (3, u1 - r, v0 + r),
    ])
      for (int k = 0; k <= steps; k++)
        _sample(cu, cv, r, (corner + k / steps) * math.pi / 2),
  ];
}

Ring circleRing(double u, double v, double radius, [int steps = 48]) =>
    <RingPoint>[
      for (int k = 0; k < steps; k++)
        _sample(u, v, radius, k * 2 * math.pi / steps),
    ];

RingPoint _sample(double u, double v, double r, double angle) {
  final double c = math.cos(angle), s = math.sin(angle);
  return (u: u + r * c, v: v + r * s, nu: c, nv: s);
}

/// The stretch of [ring] that passes [keep], in one piece.
Ring ringPart(Ring ring, bool Function(RingPoint q) keep) {
  final int n = ring.length;
  for (int i = 0; i < n; i++) {
    if (!keep(ring[i]) || keep(ring[(i + n - 1) % n])) continue;
    return <RingPoint>[
      for (int k = 0; k < n && keep(ring[(i + k) % n]); k++) ring[(i + k) % n],
    ];
  }
  return ring;
}

/// The convex outline of [input].
List<Offset> convexHull(List<Offset> input) {
  final List<Offset> points = input.toList()
    ..sort((Offset a, Offset b) {
      final int byX = a.dx.compareTo(b.dx);
      return byX != 0 ? byX : a.dy.compareTo(b.dy);
    });
  List<Offset> side(Iterable<Offset> ordered) {
    final List<Offset> out = <Offset>[];
    for (final Offset p in ordered) {
      while (out.length > 1) {
        final Offset a = out[out.length - 1] - out[out.length - 2];
        final Offset b = p - out[out.length - 2];
        if (a.dx * b.dy - a.dy * b.dx > 0) break;
        out.removeLast();
      }
      out.add(p);
    }
    return out..removeLast();
  }

  return <Offset>[...side(points), ...side(points.reversed)];
}

enum LineWeight { dim, medium, edge, bright }

/// Draws with the colours of the theme: solids are filled with the background,
/// so a near one hides those behind.
class LinePen {
  LinePen(this.canvas, this.camera, this._colors, this._ground, this._width);

  final Canvas canvas;
  final LineCamera camera;
  final Map<LineWeight, Color> _colors;
  final Color _ground;
  final double _width;

  void shape(
    List<Offset> points,
    LineWeight weight, {
    bool filled = true,
    bool closed = true,
  }) {
    if (points.length < 2) return;
    final Path path = Path()..addPolygon(points, closed);
    if (filled && closed) canvas.drawPath(path, Paint()..color = _ground);
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round
        ..strokeWidth = weight == LineWeight.bright ? _width * 1.35 : _width
        ..color = _colors[weight]!,
    );
  }

  void line(List<Offset> points, LineWeight weight) =>
      shape(points, weight, filled: false, closed: false);

  /// A solid standing on [ring]: its outline, and one soft line along the
  /// near edge of its top.
  void solid(Ring ring, Ring inner, double z0, double z1, {bool lit = false}) {
    shape(
      convexHull(<Offset>[...camera.ring(ring, z1), ...camera.ring(ring, z0)]),
      lit ? LineWeight.bright : LineWeight.edge,
    );
    line(
      camera.ring(ringPart(inner, LineCamera.facesViewer), z1),
      LineWeight.dim,
    );
  }
}

/// An object made of moving parts, one of which answers the finger.
abstract class LineFigure {
  const LineFigure();

  LineCamera get camera;

  /// Position of each part when nobody touches the figure.
  List<double> get rest;

  /// The part drawn brighter at rest, where the eye starts.
  int get restLit;

  /// Position of every part while [active] is touched.
  List<double> answer(int active);

  /// How many steps apart two parts are: the farther ones move later.
  int distance(int a, int b);

  /// The part under [point], read on the resting pose, or null. What moves is
  /// never tested, or it would slip away from the finger.
  int? hit(Offset point);

  void paint(LinePen pen, List<double> parts, int lit);
}

/// Shows a [LineFigure] and lets it answer the finger. It unfolds once when it
/// appears, and then moves only if touched.
class LineFigureView extends StatefulWidget {
  const LineFigureView({
    super.key,
    required this.figure,
    required this.ground,
    this.height = 170,
  });

  final LineFigure figure;

  /// Colour behind the figure, which also fills its solids.
  final Color ground;
  final double height;

  @override
  State<LineFigureView> createState() => _LineFigureViewState();
}

class _LineFigureViewState extends State<LineFigureView>
    with SingleTickerProviderStateMixin {
  static const double _partMs = 700;
  static const double _stepMs = 45;
  static const Cubic _curve = Cubic(0.32, 0.72, 0, 1);

  late final Ticker _ticker = createTicker(_tick);
  late List<double> _from = List<double>.filled(_figure.rest.length, 0);
  late List<double> _to = _figure.rest;
  late List<double> _now = _from;
  late int _origin = _figure.restLit;
  int? _active;
  Timer? _release;

  LineFigure get _figure => widget.figure;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _ticker.stop();
      _now = _to;
    } else if (_now != _to && !_ticker.isActive) {
      _ticker.start();
    }
  }

  @override
  void dispose() {
    _release?.cancel();
    _ticker.dispose();
    super.dispose();
  }

  void _tick(Duration elapsed) {
    final double ms = elapsed.inMicroseconds / 1000;
    bool moving = false;
    setState(() {
      _now = <double>[
        for (int i = 0; i < _to.length; i++)
          () {
            final double t =
                (ms - _figure.distance(i, _origin) * _stepMs) / _partMs;
            if (t < 1) moving = true;
            return _from[i] +
                (_to[i] - _from[i]) * _curve.transform(t.clamp(0.0, 1.0));
          }(),
      ];
    });
    if (!moving) _ticker.stop();
  }

  void _setActive(int? part) {
    if (part == _active) return;
    if (part != null) HapticFeedback.selectionClick();
    _ticker.stop();
    setState(() {
      _origin = part ?? _active ?? _figure.restLit;
      _active = part;
      _from = _now;
      _to = part == null ? _figure.rest : _figure.answer(part);
      if (MediaQuery.disableAnimationsOf(context)) _now = _to;
    });
    if (_now != _to) _ticker.start();
  }

  void _touch(PointerEvent event) {
    _release?.cancel();
    final Size box = context.size ?? LineCamera.size;
    final double scale = _scaleFor(box);
    _setActive(
      _figure.hit(
        (event.localPosition - box.center(Offset.zero)) / scale +
            LineCamera.size.center(Offset.zero),
      ),
    );
  }

  /// The answer stays long enough to be seen after a tap.
  void _lift(PointerEvent _) {
    _release?.cancel();
    _release = Timer(
      const Duration(milliseconds: 1100),
      () => _setActive(null),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return ExcludeSemantics(
      child: Listener(
        behavior: HitTestBehavior.opaque,
        onPointerDown: _touch,
        onPointerMove: _touch,
        onPointerUp: _lift,
        onPointerCancel: _lift,
        child: RepaintBoundary(
          child: CustomPaint(
            size: Size(double.infinity, widget.height),
            painter: _LineFigurePainter(
              figure: _figure,
              parts: _now,
              lit: _active ?? _figure.restLit,
              ground: widget.ground,
              ink: scheme.onSurface,
              accent: scheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}

double _scaleFor(Size box) => math.min(
      box.width / LineCamera.size.width,
      box.height / LineCamera.size.height,
    );

class _LineFigurePainter extends CustomPainter {
  const _LineFigurePainter({
    required this.figure,
    required this.parts,
    required this.lit,
    required this.ground,
    required this.ink,
    required this.accent,
  });

  final LineFigure figure;
  final List<double> parts;
  final int lit;
  final Color ground;
  final Color ink;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final double scale = _scaleFor(size);
    Color soft(double opacity) =>
        Color.alphaBlend(ink.withValues(alpha: opacity), ground);
    canvas
      ..save()
      ..translate(size.width / 2, size.height / 2)
      ..scale(scale)
      ..translate(-LineCamera.size.width / 2, -LineCamera.size.height / 2);
    figure.paint(
      LinePen(
        canvas,
        figure.camera,
        <LineWeight, Color>{
          LineWeight.dim: soft(0.16),
          LineWeight.medium: soft(0.28),
          LineWeight.edge: soft(0.46),
          LineWeight.bright: accent,
        },
        ground,
        1.1 / scale,
      ),
      parts,
      lit,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_LineFigurePainter old) =>
      old.parts != parts ||
      old.lit != lit ||
      old.ground != ground ||
      old.ink != ink ||
      old.accent != accent;
}
