import 'dart:math' as math;

import 'package:flutter/painting.dart';

import 'line_figure.dart';

double _rad(double degrees) => degrees * math.pi / 180;

/// No transactions: the tray of a till, with four note bays under their clips
/// and four coin cups, all empty. The clip over the bay touched opens.
class EmptyTillFigure extends LineFigure {
  const EmptyTillFigure();

  static const double _w = 104, _d = 74, _h = 13, _pitch = 25, _left = 3;
  static const double _arm = 35, _half = 6.4, _thick = 1.3, _hinge = 7;
  static const List<double> _open = <double>[92, 66, 20, 8];

  static final LineCamera _camera = LineCamera(2.9, <(double, double, double)>[
    (0, 0, 0),
    (_w, _d, 0),
    (_w, 0, 0),
    (0, _d, 0),
    (0, 6, _h + 36),
    (_w, 6, _h + 36),
  ]);
  static final Ring _tray = roundedRing(0, 0, _w, _d, 7);
  static final Ring _trayInner = roundedRing(1.4, 1.4, _w - 1.4, _d - 1.4, 5.6);
  static final List<Ring> _bays = <Ring>[
    for (int i = 0; i < 4; i++)
      roundedRing(_x0(i), 4, _x0(i) + _pitch - 2, 45, 3),
  ];
  static final List<Ring> _cups = <Ring>[
    for (int i = 0; i < 4; i++)
      roundedRing(_x0(i), 50, _x0(i) + _pitch - 2, 70, 9, 9),
  ];
  static final Ring _clip = roundedRing(-_half, 0, _half, _arm, 4.4);
  static final Ring _slot = roundedRing(-1.2, 7, 1.2, _arm - 9, 1.2);

  static double _x0(int i) => _left + i * _pitch;

  @override
  LineCamera get camera => _camera;
  @override
  List<double> get rest => const <double>[10, 74, 14, 20];
  @override
  int get restLit => 1;
  @override
  int distance(int a, int b) => (a - b).abs();
  @override
  List<double> answer(int active) =>
      <double>[for (int i = 0; i < 4; i++) _open[distance(i, active)]];

  @override
  int? hit(Offset point) {
    final Offset p = _camera.ground(point, _h);
    if (p.dx < -2 || p.dx > _w + 2 || p.dy < -16 || p.dy > _d + 4) return null;
    return ((p.dx - _left + 1) / _pitch).floor().clamp(0, 3);
  }

  @override
  void paint(LinePen pen, List<double> parts, int lit) {
    pen.solid(_tray, _trayInner, 0, _h);
    for (int i = 0; i < 4; i++) {
      _well(pen, _bays[i], 8);
      _well(pen, _cups[i], 5);
    }
    for (int i = 0; i < 4; i++) {
      _paintClip(pen, _x0(i) + (_pitch - 2) / 2, parts[i], i == lit);
    }
  }

  /// A hole in the top: its mouth, and the seam of its far walls on the floor.
  void _well(LinePen pen, Ring ring, double depth) {
    pen
      ..shape(_camera.ring(ring, _h), LineWeight.medium)
      ..line(
        _camera.ring(
          ringPart(ring, (RingPoint q) => !LineCamera.facesViewer(q)),
          _h - depth,
        ),
        LineWeight.dim,
      );
  }

  void _paintClip(LinePen pen, double x, double degrees, bool lit) {
    final double s = math.sin(_rad(degrees)), c = math.cos(_rad(degrees));
    List<Offset> at(Ring ring, double t) => <Offset>[
          for (final RingPoint q in ring)
            _camera.at(
              x + q.u,
              _hinge + q.v * c + t * s,
              _h + 1 + q.v * s - t * c,
            ),
        ];
    pen
      ..shape(at(_clip, _thick), LineWeight.dim)
      ..shape(at(_clip, 0), lit ? LineWeight.bright : LineWeight.edge)
      ..shape(at(_slot, 0), LineWeight.dim)
      ..line(<Offset>[
        _camera.at(x - 9.5, _hinge, _h + 1),
        _camera.at(x + 9.5, _hinge, _h + 1),
      ], LineWeight.medium);
  }
}

/// No recurring payments: twelve keys round a hub, one for each month, with an
/// empty dish. The one touched rises and the wave runs round both ways.
class EmptyYearFigure extends LineFigure {
  const EmptyYearFigure();

  static const int _n = 12;
  static const double _near = 22, _far = 52;
  static const List<double> _lift = <double>[16, 8, 4, 2, 1, 0, 0];

  static final LineCamera _camera = LineCamera(3, <(double, double, double)>[
    (-60, 0, 0),
    (60, 0, 0),
    (0, -60, 0),
    (0, 60, 0),
    (-40, -40, 26),
    (40, 40, -3),
  ]);
  static final Ring _plate = circleRing(0, 0, 59, 72);
  static final Ring _plateInner = circleRing(0, 0, 57.4, 72);
  static final Ring _hub = circleRing(0, 0, 15, 40);
  static final Ring _hubInner = circleRing(0, 0, 13.5, 40);
  static final List<double> _angles = <double>[
    for (int i = 0; i < _n; i++) _rad(100 + i * 360 / _n),
  ];
  static final List<Ring> _keys = <Ring>[
    for (final double a in _angles) _wedge(_near, _far, 1, a),
  ];
  static final List<Ring> _keysInner = <Ring>[
    for (final double a in _angles) _wedge(_near + 1.5, _far - 1.5, 0.84, a),
  ];
  static final List<Ring> _dishes = <Ring>[
    for (final double a in _angles)
      circleRing(math.cos(a) * 42, math.sin(a) * 42, 4.6, 20),
  ];

  /// Keys from the farthest to the nearest.
  static final List<int> _order = List<int>.generate(_n, (int i) => i)
    ..sort((int a, int b) => _depth(a).compareTo(_depth(b)));

  static double _depth(int i) => math.cos(_angles[i]) + math.sin(_angles[i]);
  static double _base(int i) => 5 + i * 1.75;

  /// A straight key, rounded and then bent into a slice of the circle.
  static Ring _wedge(double near, double far, double width, double angle) {
    final double c = math.cos(angle), s = math.sin(angle);
    final double spread = math.tan(_rad(12.6)) / 9;
    return <RingPoint>[
      for (final RingPoint q
          in roundedRing(near, -9 * width, far, 9 * width, 3))
        (
          u: q.u * c - q.v * q.u * spread * s,
          v: q.u * s + q.v * q.u * spread * c,
          nu: q.nu * c - q.nv * s,
          nv: q.nu * s + q.nv * c,
        ),
    ];
  }

  @override
  LineCamera get camera => _camera;
  @override
  List<double> get rest => <double>[for (int i = 0; i < _n; i++) _base(i)];
  @override
  int get restLit => _n - 1;
  @override
  int distance(int a, int b) {
    final int d = (a - b).abs();
    return math.min(d, _n - d);
  }

  @override
  List<double> answer(int active) => <double>[
        for (int i = 0; i < _n; i++) _base(i) + _lift[distance(i, active)],
      ];

  @override
  int? hit(Offset point) {
    int? best;
    double nearest = 15;
    for (int i = 0; i < _n; i++) {
      final Offset middle = Offset.fromDirection(
        _angles[i],
        (_near + _far) / 2,
      );
      final double d = (_camera.ground(point, _base(i)) - middle).distance;
      if (d < nearest) {
        nearest = d;
        best = i;
      }
    }
    return best;
  }

  @override
  void paint(LinePen pen, List<double> parts, int lit) {
    pen.solid(_plate, _plateInner, -3, 0);
    bool hub = false;
    for (final int i in _order) {
      if (!hub && _depth(i) > 0) {
        pen.solid(_hub, _hubInner, 0, 9);
        hub = true;
      }
      pen
        ..solid(_keys[i], _keysInner[i], 0, parts[i], lit: i == lit)
        ..shape(
          _camera.ring(_dishes[i], parts[i]),
          LineWeight.dim,
          filled: false,
        );
    }
  }
}

/// Nothing found: a chest of nine drawers. The one touched slides out, its
/// neighbours follow a little, and all of them are empty.
class EmptyDrawersFigure extends LineFigure {
  const EmptyDrawersFigure();

  static const double _w = 90, _d = 34, _h = 70, _dw = 27, _dh = 20;
  static const double _face = 2.6, _wall = 2.2, _stepX = 28.5, _stepZ = 22;
  static const List<double> _pull = <double>[27, 7, 3, 0, 0];

  static final LineCamera _camera = LineCamera(2.55, <(double, double, double)>[
    (0, 0, 0),
    (_w, 0, 0),
    (0, 0, _h),
    (_w, 0, _h),
    (0, _d + 30, 0),
    (_w, _d + 30, 0),
  ]);
  static final Ring _chest = roundedRing(0, 0, _w, _d, 4);
  static final Ring _chestInner = roundedRing(1.4, 1.4, _w - 1.4, _d - 1.4, 2.6);

  static double _x(int i) => 3 + i % 3 * _stepX;
  static double _z(int i) => 3 + i ~/ 3 * _stepZ;

  @override
  LineCamera get camera => _camera;
  @override
  List<double> get rest => const <double>[0, 0, 0, 0, 0, 17, 5, 0, 0];
  @override
  int get restLit => 5;
  @override
  int distance(int a, int b) =>
      (a % 3 - b % 3).abs() + (a ~/ 3 - b ~/ 3).abs();
  @override
  List<double> answer(int active) =>
      <double>[for (int i = 0; i < 9; i++) _pull[distance(i, active)]];

  @override
  int? hit(Offset point) {
    // On the front of the closed chest, which never moves.
    final Offset o = _camera.at(0, _d + _face, 0);
    final Offset ex = _camera.at(1, _d + _face, 0) - o;
    final Offset ez = _camera.at(0, _d + _face, 1) - o;
    final Offset q = point - o;
    final double det = ex.dx * ez.dy - ex.dy * ez.dx;
    final double x = (q.dx * ez.dy - q.dy * ez.dx) / det;
    final double z = (ex.dx * q.dy - ex.dy * q.dx) / det;
    if (x < -2 || x > _w + 2 || z < -2 || z > _h + 2) return null;
    return ((z - 2) / _stepZ).floor().clamp(0, 2) * 3 +
        ((x - 2) / _stepX).floor().clamp(0, 2);
  }

  @override
  void paint(LinePen pen, List<double> parts, int lit) {
    pen.solid(_chest, _chestInner, 0, _h);
    for (int i = 0; i < 9; i++) {
      _drawer(pen, _x(i), _z(i), parts[i], i == lit);
    }
  }

  void _drawer(LinePen pen, double x, double z, double out, bool lit) {
    final double y = _d + out;
    // A shape of the front, seen on a plane parallel to it.
    List<Offset> on(Ring ring, double depth) => <Offset>[
          for (final RingPoint q in ring) _camera.at(x + q.u, depth, z + q.v),
        ];
    if (out > 0.3) {
      final Ring box = roundedRing(1.6, 1.2, _dw - 1.6, _dh - 2.6, 1.6);
      pen.shape(
        convexHull(<Offset>[...on(box, _d), ...on(box, y)]),
        LineWeight.edge,
      );
    }
    if (out > 3.5) {
      final double left = x + 1.6 + _wall, right = x + _dw - 1.6 - _wall;
      final double top = z + _dh - 2.6, low = top - math.min(9, out * 0.55);
      pen
        ..shape(<Offset>[
          _camera.at(left, _d, top),
          _camera.at(right, _d, top),
          _camera.at(right, y - 0.6, top),
          _camera.at(left, y - 0.6, top),
        ], LineWeight.medium)
        ..line(<Offset>[
          _camera.at(left, y - 0.6, low),
          _camera.at(left, _d, low),
          _camera.at(right, _d, low),
        ], LineWeight.dim);
    }
    final double front = y + _face;
    final Ring face = roundedRing(0, 0, _dw, _dh, 3);
    pen
      ..shape(
        convexHull(<Offset>[...on(face, y), ...on(face, front)]),
        lit ? LineWeight.bright : LineWeight.edge,
      )
      ..shape(
        on(roundedRing(1.4, 1.4, _dw - 1.4, _dh - 1.4, 1.8), front),
        LineWeight.dim,
      )
      ..shape(
        on(roundedRing(7.5, 11.5, _dw - 7.5, 16.5, 1), front),
        LineWeight.medium,
      )
      ..shape(
        on(roundedRing(9.5, 5, _dw - 9.5, 7.6, 1.3), front),
        LineWeight.medium,
      );
  }
}
