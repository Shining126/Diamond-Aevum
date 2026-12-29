import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/services/app_logger.dart';

/// Wraps the whole app and plays the "everything goes in the bin" animation
/// while the data is being erased: a picture of the current screen is sucked
/// into a trash can, whose lid then closes.
class DataEraseOverlay extends StatefulWidget {
  const DataEraseOverlay({
    super.key,
    required this.onRunningChanged,
    required this.child,
  });

  /// `true` once the screen is covered, `false` when the animation is over.
  final ValueChanged<bool> onRunningChanged;
  final Widget child;

  static DataEraseOverlayState? maybeOf(BuildContext context) =>
      context.findAncestorStateOfType<DataEraseOverlayState>();

  @override
  State<DataEraseOverlay> createState() => DataEraseOverlayState();
}

class DataEraseOverlayState extends State<DataEraseOverlay>
    with SingleTickerProviderStateMixin {
  final GlobalKey _boundaryKey = GlobalKey();
  late final AnimationController _controller;

  bool _busy = false;
  bool _lidFeedbackDone = false;
  ui.Image? _screen;
  ui.ImageShader? _shader;
  Color _background = Colors.black;
  Color _binColor = Colors.white;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3400),
    )..addListener(_onTick);
  }

  /// Runs [erase] and the animation together; completes when both are over.
  Future<void> play(Future<void> Function() erase) async {
    if (_busy) return;
    if (MediaQuery.disableAnimationsOf(context)) return erase();

    setState(() => _busy = true);
    // Let the confirmation dialog fade out before taking the picture.
    await Future<void>.delayed(const Duration(milliseconds: 260));
    if (!mounted) return erase();
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return erase();

    if (!_captureScreen()) {
      setState(() => _busy = false);
      return erase();
    }
    final ThemeData theme = Theme.of(context);
    setState(() {
      _background = theme.scaffoldBackgroundColor;
      _binColor = theme.colorScheme.onSurface;
      _lidFeedbackDone = false;
    });
    widget.onRunningChanged(true);
    try {
      await Future.wait<void>(<Future<void>>[
        erase(),
        _controller.forward(from: 0).orCancel.catchError(
              (Object _) {},
              test: (Object e) => e is TickerCanceled,
            ),
      ]);
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
          _disposeScreen();
        });
        widget.onRunningChanged(false);
      }
    }
  }

  bool _captureScreen() {
    final RenderObject? boundary =
        _boundaryKey.currentContext?.findRenderObject();
    if (boundary is! RenderRepaintBoundary) return false;
    try {
      final ui.Image image = boundary.toImageSync(
        pixelRatio: math.min(MediaQuery.devicePixelRatioOf(context), 2),
      );
      final double scale = boundary.size.width / image.width;
      _screen = image;
      _shader = ui.ImageShader(
        image,
        TileMode.clamp,
        TileMode.clamp,
        Matrix4.diagonal3Values(scale, scale, 1).storage,
      );
      return true;
    } on Exception catch (e) {
      AppLogger.instance.warn('PRIVACY', 'Erase animation skipped: $e');
      return false;
    }
  }

  void _onTick() {
    if (!_lidFeedbackDone && _controller.value >= _EraseTimeline.lidShut) {
      _lidFeedbackDone = true;
      HapticFeedback.heavyImpact();
    }
  }

  void _disposeScreen() {
    _shader?.dispose();
    _shader = null;
    _screen?.dispose();
    _screen = null;
  }

  @override
  void dispose() {
    _controller.dispose();
    _disposeScreen();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ui.ImageShader? shader = _shader;
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        AbsorbPointer(
          absorbing: _busy,
          child: RepaintBoundary(key: _boundaryKey, child: widget.child),
        ),
        if (shader != null)
          CustomPaint(
            painter: DataErasePainter(
              progress: _controller,
              screen: shader,
              background: _background,
              // Erasing resets the theme: end on the colour that comes next.
              endBackground: Theme.of(context).scaffoldBackgroundColor,
              binColor: _binColor,
            ),
          ),
      ],
    );
  }
}

/// Animation phases, as fractions of the whole duration.
abstract final class _EraseTimeline {
  static const double binInEnd = 0.16;
  static const double suckStart = 0.13;
  static const double suckEnd = 0.70;
  static const double lidShut = 0.79;
  static const double binOutStart = 0.89;
}

@visibleForTesting
class DataErasePainter extends CustomPainter {
  DataErasePainter({
    required this.progress,
    required this.screen,
    required this.background,
    required this.endBackground,
    required this.binColor,
  }) : super(repaint: progress);

  final Animation<double> progress;
  final ui.ImageShader screen;
  final Color background;
  final Color endBackground;
  final Color binColor;

  static const int _columns = 16;
  static const int _rows = 30;
  static const double _binHeight = 83;
  static const double _binSize = 1.2;

  static double _phase(double t, double from, double to) =>
      ((t - from) / (to - from)).clamp(0.0, 1.0);

  @override
  void paint(Canvas canvas, Size size) {
    final double t = progress.value;
    final double out = _phase(t, _EraseTimeline.binOutStart, 1);
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = Color.lerp(background, endBackground, out)!,
    );

    final double binIn = Curves.easeOutBack
        .transform(_phase(t, 0, _EraseTimeline.binInEnd));
    final double binScale =
        binIn * (1 - Curves.easeInBack.transform(out)).clamp(0.0, 1.2);
    final Offset mouth = Offset(size.width / 2, size.height * 0.66);
    final double suck =
        _phase(t, _EraseTimeline.suckStart, _EraseTimeline.suckEnd);

    if (suck < 1) _paintScreen(canvas, size, mouth, suck);
    if (binScale <= 0) return;

    canvas.save();
    canvas.translate(mouth.dx, mouth.dy);
    // The bin trembles while it swallows and squashes when the lid shuts.
    final double tremble = suck > 0 && suck < 1
        ? math.sin(t * 260) * 1.8 * math.sin(suck * math.pi)
        : 0;
    final double squash = math.sin(
          _phase(t, _EraseTimeline.lidShut, _EraseTimeline.binOutStart) *
              math.pi,
        ) *
        0.07;
    canvas.translate(tremble, _binHeight * _binSize);
    canvas.scale(
      _binSize * binScale * (1 + squash),
      _binSize * binScale * (1 - squash),
    );
    canvas.translate(0, -_binHeight);
    _paintBin(canvas, t);
    canvas.restore();
  }

  /// Bends the picture as a mesh: the points closest to the bin leave first,
  /// and the rest of the screen stretches after them with a slight swirl.
  void _paintScreen(Canvas canvas, Size size, Offset mouth, double suck) {
    final double farthest = <Offset>[
      Offset.zero,
      Offset(size.width, 0),
      Offset(0, size.height),
      Offset(size.width, size.height),
    ].map((Offset c) => (c - mouth).distance).reduce(math.max);

    final Float32List points =
        Float32List((_columns + 1) * (_rows + 1) * 2);
    final Float32List source = Float32List(points.length);
    int i = 0;
    for (int row = 0; row <= _rows; row++) {
      for (int col = 0; col <= _columns; col++) {
        final double x = size.width * col / _columns;
        final double y = size.height * row / _rows;
        final double dx = x - mouth.dx;
        final double dy = y - mouth.dy;
        final double delay =
            0.5 * math.sqrt(dx * dx + dy * dy) / farthest;
        final double pull = Curves.easeInCubic
            .transform(((suck - delay) / 0.5).clamp(0.0, 1.0));
        final double angle = pull * 1.1;
        final double keep = 1 - pull;
        final double cos = math.cos(angle) * keep;
        final double sin = math.sin(angle) * keep;
        source[i] = x;
        source[i + 1] = y;
        points[i] = mouth.dx + dx * cos - dy * sin;
        points[i + 1] = mouth.dy + dx * sin + dy * cos;
        i += 2;
      }
    }

    final Uint16List indices = Uint16List(_columns * _rows * 6);
    int k = 0;
    for (int row = 0; row < _rows; row++) {
      for (int col = 0; col < _columns; col++) {
        final int a = row * (_columns + 1) + col;
        final int b = a + _columns + 1;
        indices
          ..[k++] = a
          ..[k++] = a + 1
          ..[k++] = b
          ..[k++] = a + 1
          ..[k++] = b + 1
          ..[k++] = b;
      }
    }

    final ui.Vertices mesh = ui.Vertices.raw(
      ui.VertexMode.triangles,
      points,
      textureCoordinates: source,
      indices: indices,
    );
    canvas.drawVertices(mesh, BlendMode.srcOver, Paint()..shader = screen);
    mesh.dispose();
  }

  // Same geometry as `assets/icon/erase_bin.svg`: origin at the centre of the
  // bin's mouth.
  static final Path _can = Path()
    ..moveTo(-34, 0)
    ..lineTo(-29.5, 67)
    ..quadraticBezierTo(-28.6, 80, -16, 80)
    ..lineTo(16, 80)
    ..quadraticBezierTo(28.6, 80, 29.5, 67)
    ..lineTo(34, 0);

  static final Path _ribs = Path()
    ..moveTo(-11, 22)
    ..lineTo(-9.5, 58)
    ..moveTo(11, 22)
    ..lineTo(9.5, 58);

  static final Path _lid = Path()
    ..moveTo(-44, 0)
    ..lineTo(44, 0)
    ..moveTo(-15, 0)
    ..lineTo(-13, -9)
    ..quadraticBezierTo(-11.6, -15, -5.5, -15)
    ..lineTo(5.5, -15)
    ..quadraticBezierTo(11.6, -15, 13, -9)
    ..lineTo(15, 0);

  void _paintBin(Canvas canvas, double t) {
    Paint stroke(Color color, double width) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    // An edge in the background colour keeps the icon readable over the screen.
    final Paint edge = stroke(background, 15);
    final Paint line = stroke(binColor, 6);

    canvas
      ..drawPath(_can, edge)
      ..drawPath(_can, Paint()..color = background)
      ..drawPath(_can, line)
      ..drawPath(_ribs, stroke(binColor, 5));

    // The lid lifts off and tilts, then drops back into place.
    final double opening = Curves.easeOutBack.transform(
      _phase(t, 0.07, _EraseTimeline.binInEnd + 0.03),
    );
    final double closing = Curves.easeInCubic.transform(
      _phase(t, _EraseTimeline.suckEnd, _EraseTimeline.lidShut),
    );
    final double open = opening * (1 - closing);
    canvas
      ..save()
      ..translate(12 * open, -34 * open)
      ..rotate(0.36 * open)
      ..drawPath(_lid, edge)
      ..drawPath(_lid, line)
      ..restore();
  }

  @override
  bool shouldRepaint(DataErasePainter old) =>
      old.screen != screen ||
      old.endBackground != endBackground ||
      old.background != background;
}
