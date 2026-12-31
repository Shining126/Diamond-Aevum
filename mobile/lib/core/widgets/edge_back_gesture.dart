import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../icons/pixii_icons.dart';

/// Android's gesture to go back, for the places where iOS has none: a drag from
/// the left edge, with an arrow that follows the finger. On Android the system
/// has its own, handled with a [PopScope].
class EdgeBackGesture extends StatefulWidget {
  const EdgeBackGesture({
    super.key,
    required this.enabled,
    required this.onBack,
    required this.child,
  });

  final bool enabled;
  final VoidCallback onBack;
  final Widget child;

  @override
  State<EdgeBackGesture> createState() => _EdgeBackGestureState();
}

class _EdgeBackGestureState extends State<EdgeBackGesture> {
  static const double _edge = 24;
  static const double _distance = 64;

  /// Where the finger is, while dragging.
  double? _y;
  double _dragged = 0;

  bool get _far => _dragged >= _distance;

  void _update(DragUpdateDetails details) {
    final bool wasFar = _far;
    setState(() {
      _dragged += details.delta.dx;
      _y = details.localPosition.dy;
    });
    if (_far && !wasFar) HapticFeedback.selectionClick();
  }

  void _end(double velocity) {
    final bool back = velocity > -100 && (_far || velocity > 500);
    setState(() {
      _y = null;
      _dragged = 0;
    });
    if (back) widget.onBack();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool active =
        widget.enabled && defaultTargetPlatform == TargetPlatform.iOS;
    final double? y = active ? _y : null;
    final double shown = (_dragged / _distance).clamp(0.0, 1.0);
    return Stack(
      children: <Widget>[
        widget.child,
        if (active)
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: _edge,
            child: GestureDetector(
              key: const ValueKey<String>('edge-back'),
              // Taps still reach what is underneath.
              behavior: HitTestBehavior.translucent,
              excludeFromSemantics: true,
              onHorizontalDragStart: (DragStartDetails d) => setState(() {
                _dragged = 0;
                _y = d.localPosition.dy;
              }),
              onHorizontalDragUpdate: _update,
              onHorizontalDragEnd: (DragEndDetails d) =>
                  _end(d.primaryVelocity ?? 0),
              onHorizontalDragCancel: () => _end(double.negativeInfinity),
            ),
          ),
        // Last, so that showing it does not interrupt the drag.
        if (y != null)
          Positioned(
            left: 0,
            top: y - 46,
            child: IgnorePointer(
              child: Container(
                width: 46 * shown,
                height: 92,
                clipBehavior: Clip.hardEdge,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: scheme.onSurface.withValues(alpha: _far ? 1 : 0.55),
                  borderRadius: const BorderRadius.horizontal(
                    right: Radius.circular(46),
                  ),
                ),
                child: OverflowBox(
                  maxWidth: 46,
                  child: Icon(
                    PixiiIcons.chevronLeft,
                    size: 22,
                    color: scheme.surface,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
