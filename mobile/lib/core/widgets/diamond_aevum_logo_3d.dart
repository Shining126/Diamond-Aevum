import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'diamond_aevum_art.dart';

/// The app icon as a solid 3D tile with the flower in relief on both faces.
///
/// It spins on its own, stops while touched, follows the finger when dragged,
/// and resumes with the momentum of the last swipe. When the system asks for
/// reduced motion it stays still until dragged.
class DiamondAevumLogo3D extends StatefulWidget {
  const DiamondAevumLogo3D({super.key, this.size = 132});

  /// Side of the tile; the widget reserves extra room for the rotation.
  final double size;

  @override
  State<DiamondAevumLogo3D> createState() => DiamondAevumLogo3DState();
}

@visibleForTesting
class DiamondAevumLogo3DState extends State<DiamondAevumLogo3D>
    with SingleTickerProviderStateMixin {
  static const double _autoSpeed = 0.75; // radians per second
  static const double _restPitch = -0.16;
  static const double _dragSensitivity = 0.012;
  static const double _maxPitch = 0.95;
  static const double _maxSpeed = 14;

  late final Ticker _ticker;
  final ValueNotifier<Offset> _pose =
      ValueNotifier<Offset>(const Offset(-0.45, _restPitch));
  Duration _lastTick = Duration.zero;
  double _speed = _autoSpeed;
  int? _pointer;
  Duration _lastMove = Duration.zero;
  bool _reduceMotion = false;

  double get yaw => _pose.value.dx;
  double get pitch => _pose.value.dy;
  bool get isHeld => _pointer != null;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (_reduceMotion) {
      _ticker.stop();
    } else if (!_ticker.isActive) {
      _lastTick = Duration.zero;
      _ticker.start();
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    _pose.dispose();
    super.dispose();
  }

  void _onTick(Duration now) {
    final double dt =
        math.min((now - _lastTick).inMicroseconds / 1e6, 0.05);
    _lastTick = now;
    if (isHeld) return;
    final double ease = 1 - math.exp(-dt * 1.6);
    _speed += ((_speed < 0 ? -_autoSpeed : _autoSpeed) - _speed) * ease;
    _pose.value = Offset(
      (yaw + _speed * dt) % (2 * math.pi),
      pitch + (_restPitch - pitch) * ease,
    );
  }

  void _onDown(PointerDownEvent event) {
    if (isHeld) return;
    _pointer = event.pointer;
    _lastMove = event.timeStamp;
    _speed = 0;
    HapticFeedback.selectionClick();
  }

  void _onMove(PointerMoveEvent event) {
    if (event.pointer != _pointer) return;
    final double turn = event.delta.dx * _dragSensitivity;
    final double dt = (event.timeStamp - _lastMove).inMicroseconds / 1e6;
    _lastMove = event.timeStamp;
    if (dt > 0) {
      _speed = (_speed * 0.6 + turn / dt * 0.4).clamp(-_maxSpeed, _maxSpeed);
    }
    _pose.value = Offset(
      yaw + turn,
      (pitch - event.delta.dy * _dragSensitivity).clamp(-_maxPitch, _maxPitch),
    );
  }

  void _onEnd(PointerEvent event) {
    if (event.pointer != _pointer) return;
    _pointer = null;
    // A pause before lifting means the user placed it there: no leftover spin.
    if (event.timeStamp - _lastMove > const Duration(milliseconds: 90)) {
      _speed = 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Semantics(
      image: true,
      label: 'Diamond-Aevum',
      child: RawGestureDetector(
        // Claims the touch so dragging never scrolls the page behind.
        gestures: <Type, GestureRecognizerFactory>{
          EagerGestureRecognizer:
              GestureRecognizerFactoryWithHandlers<EagerGestureRecognizer>(
            EagerGestureRecognizer.new,
            (EagerGestureRecognizer _) {},
          ),
        },
        child: Listener(
          behavior: HitTestBehavior.opaque,
          onPointerDown: _onDown,
          onPointerMove: _onMove,
          onPointerUp: _onEnd,
          onPointerCancel: _onEnd,
          child: RepaintBoundary(
            child: CustomPaint(
              size: Size(widget.size * 1.4, widget.size * 1.45),
              painter: _Tile3DPainter(
                pose: _pose,
                side: widget.size,
                isDark: isDark,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Tile3DPainter extends CustomPainter {
  _Tile3DPainter({
    required this.pose,
    required this.side,
    required this.isDark,
  }) : super(repaint: pose);

  final ValueNotifier<Offset> pose;
  final double side;
  final bool isDark;

  static const double _perspective = 0.26;
  static const double _cornerRatio = 0.24;
  static const double _depthRatio = 0.15;
  static const double _reliefRatio = 0.055;
  static const int _arcSteps = 10;

  /// Unit-square rounded outline: point and outward normal, clockwise.
  static final List<(Offset, Offset)> _outline = () {
    final List<(Offset, Offset)> points = <(Offset, Offset)>[];
    const double inner = 0.5 - _cornerRatio;
    const List<Offset> centers = <Offset>[
      Offset(inner, inner),
      Offset(-inner, inner),
      Offset(-inner, -inner),
      Offset(inner, -inner),
    ];
    for (int corner = 0; corner < 4; corner++) {
      for (int i = 0; i <= _arcSteps; i++) {
        final double angle = (corner + i / _arcSteps) * math.pi / 2;
        final Offset normal = Offset(math.cos(angle), math.sin(angle));
        points.add((centers[corner] + normal * _cornerRatio, normal));
      }
    }
    return points;
  }();

  @override
  void paint(Canvas canvas, Size size) {
    final double yaw = pose.value.dx;
    final double pitch = pose.value.dy;
    final double depth = side * _depthRatio;
    final Offset center = Offset(size.width / 2, size.height * 0.47);

    // Ground shadow narrows as the tile turns edge-on.
    final double spread = 0.42 + 0.58 * math.cos(yaw).abs();
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(center.dx, center.dy + side * 0.64),
        width: side * 0.86 * spread,
        height: side * 0.11,
      ),
      Paint()
        ..color = Colors.black.withValues(alpha: isDark ? 0.55 : 0.17)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, side * 0.055),
    );

    // Positive z points away from the viewer.
    final Matrix4 view = Matrix4.identity()
      ..setEntry(3, 2, _perspective / side)
      ..multiply(Matrix4.rotationX(pitch))
      ..multiply(Matrix4.rotationY(yaw));

    canvas.save();
    canvas.translate(center.dx, center.dy);
    _paintEdge(canvas, view, depth);

    final bool frontVisible = math.cos(yaw) * math.cos(pitch) > 0;
    final Matrix4 face = frontVisible
        ? view
        : view.multiplied(Matrix4.rotationY(math.pi));
    _paintFace(canvas, face, depth, yaw, pitch);
    canvas.restore();
  }

  void _paintEdge(Canvas canvas, Matrix4 view, double depth) {
    final int count = _outline.length;
    final Float32List positions = Float32List(count * 12);
    final Int32List colors = Int32List(count * 6);
    final List<double> m = view.storage;

    Offset project(Offset p, double z) {
      final double w = m[3] * p.dx + m[7] * p.dy + m[11] * z + m[15];
      return Offset(
        (m[0] * p.dx + m[4] * p.dy + m[8] * z) / w,
        (m[1] * p.dx + m[5] * p.dy + m[9] * z) / w,
      );
    }

    int used = 0;
    for (int i = 0; i < count; i++) {
      final (Offset a, Offset na) = _outline[i];
      final (Offset b, Offset nb) = _outline[(i + 1) % count];
      final Offset a0 = project(a * side, -depth / 2);
      final Offset b0 = project(b * side, -depth / 2);
      final Offset b1 = project(b * side, depth / 2);
      final Offset a1 = project(a * side, depth / 2);

      final Offset normal = na + nb;
      final double length = normal.distance;
      final double nx =
          (m[0] * normal.dx + m[4] * normal.dy) / length;
      final double ny =
          (m[1] * normal.dx + m[5] * normal.dy) / length;
      final double nz =
          (m[2] * normal.dx + m[6] * normal.dy) / length;
      // Skip walls facing away from the camera, perspective included.
      final double reach =
          (normal.dx * a.dx + normal.dy * a.dy) / length;
      if (nz >= -_perspective * reach) continue;
      final double light =
          (0.42 - 0.34 * nx - 0.42 * ny - 0.34 * nz).clamp(0.0, 1.0);
      final int color = Color.lerp(
        const Color(0xFF7F90A8),
        const Color(0xFFF4F7FB),
        light,
      )!
          .toARGB32();

      final List<Offset> triangles = <Offset>[a0, b0, b1, a0, b1, a1];
      for (final Offset p in triangles) {
        positions[used * 2] = p.dx;
        positions[used * 2 + 1] = p.dy;
        colors[used] = color;
        used++;
      }
    }
    final ui.Vertices vertices = ui.Vertices.raw(
      ui.VertexMode.triangles,
      Float32List.sublistView(positions, 0, used * 2),
      colors: Int32List.sublistView(colors, 0, used),
    );
    canvas.drawVertices(vertices, BlendMode.dst, Paint());
    vertices.dispose();
  }

  void _paintFace(
    Canvas canvas,
    Matrix4 face,
    double depth,
    double yaw,
    double pitch,
  ) {
    final Rect rect = Rect.fromCenter(
      center: Offset.zero,
      width: side,
      height: side,
    );
    final RRect tile =
        RRect.fromRectAndRadius(rect, Radius.circular(side * _cornerRatio));

    canvas.save();
    canvas.transform(
      face.multiplied(Matrix4.translationValues(0, 0, -depth / 2)).storage,
    );
    canvas.drawRRect(
      tile,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color(0xFFFFFFFF),
            Color(0xFFF8FAFC),
            Color(0xFFE2E9F2),
          ],
          stops: <double>[0.0, 0.6, 1.0],
        ).createShader(rect),
    );
    canvas.save();
    canvas.clipRRect(tile);
    // The flower's shadow slides opposite to the tilt, which sells the relief.
    canvas.save();
    canvas.translate(side * 0.012, side * 0.028);
    _flower(canvas, tint: const Color(0xFF0F172A).withValues(alpha: 0.13));
    canvas.restore();
    // Specular band sweeping across the face as it turns.
    final double sweep = math.sin(yaw * (math.cos(yaw) < 0 ? -1 : 1)) * 1.9;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment(sweep - 0.55, -1),
          end: Alignment(sweep + 0.55, 1),
          colors: <Color>[
            Colors.white.withValues(alpha: 0),
            Colors.white.withValues(alpha: 0.9),
            Colors.white.withValues(alpha: 0),
          ],
        ).createShader(rect),
    );
    canvas.restore();
    canvas.drawRRect(
      tile.deflate(0.5),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = isDark
            ? Colors.white.withValues(alpha: 0.7)
            : const Color(0xFFCBD5E1).withValues(alpha: 0.7),
    );
    canvas.restore();

    canvas.save();
    canvas.transform(
      face
          .multiplied(
            Matrix4.translationValues(0, 0, -depth / 2 - side * _reliefRatio),
          )
          .storage,
    );
    _flower(canvas);
    canvas.restore();
  }

  void _flower(Canvas canvas, {Color? tint}) {
    canvas.save();
    canvas.scale(side / 512);
    canvas.translate(-256, -256);
    DiamondAevumArt.paintFlower(canvas, tint: tint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _Tile3DPainter oldDelegate) =>
      oldDelegate.side != side ||
      oldDelegate.isDark != isDark ||
      oldDelegate.pose != pose;
}
