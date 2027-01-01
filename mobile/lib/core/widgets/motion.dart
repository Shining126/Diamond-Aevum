import 'package:material_ui/material_ui.dart';

/// Shared movements of the app. Each one shows its final state at once when
/// the system asks for less motion.
Duration motionDuration(BuildContext context, int milliseconds) =>
    MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : Duration(milliseconds: milliseconds);

/// Keeps every page alive and lets the newly selected one fade in while it
/// slides a short way from the side of its tab.
class TabTransitionStack extends StatefulWidget {
  const TabTransitionStack({
    super.key,
    required this.index,
    required this.children,
  });

  final int index;
  final List<Widget> children;

  @override
  State<TabTransitionStack> createState() => _TabTransitionStackState();
}

class _TabTransitionStackState extends State<TabTransitionStack>
    with SingleTickerProviderStateMixin {
  static const double _travel = 28;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
    value: 1,
  );
  late final Animation<double> _entry = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  );
  // Starting from zero would leave the screen empty for a moment.
  late final Animation<double> _opacity =
      Tween<double>(begin: 0.35, end: 1).animate(_entry);
  double _side = 1;

  @override
  void didUpdateWidget(TabTransitionStack oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.index == widget.index) return;
    _side = widget.index > oldWidget.index ? 1 : -1;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
        opacity: _opacity,
        child: AnimatedBuilder(
          animation: _entry,
          builder: (_, Widget? child) => Transform.translate(
            offset: Offset(_side * _travel * (1 - _entry.value), 0),
            child: child,
          ),
          child: IndexedStack(index: widget.index, children: widget.children),
        ),
      );
}

/// Highlight that slides under a row of [count] equal items.
/// Place it in a [Stack], below the row.
class SlidingHighlight extends StatelessWidget {
  const SlidingHighlight({
    super.key,
    required this.index,
    required this.count,
    required this.decoration,
  });

  final int index;
  final int count;
  final Decoration decoration;

  @override
  Widget build(BuildContext context) => Positioned.fill(
        child: AnimatedAlign(
          duration: motionDuration(context, 260),
          curve: Curves.easeOutCubic,
          alignment: AlignmentDirectional(
            count < 2 ? 0 : 2 * index / (count - 1) - 1,
            0,
          ),
          child: FractionallySizedBox(
            widthFactor: 1 / count,
            heightFactor: 1,
            child: DecoratedBox(decoration: decoration),
          ),
        ),
      );
}

/// Tap target that shrinks slightly under the finger. A quick tap still plays
/// the whole press, so the answer is always visible.
class PressScale extends StatefulWidget {
  const PressScale({super.key, required this.onTap, required this.child});

  final VoidCallback onTap;
  final Widget child;

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 90),
    reverseDuration: const Duration(milliseconds: 200),
  );
  late final Animation<double> _scale = Tween<double>(begin: 1, end: 0.94)
      .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

  void _press() {
    if (!MediaQuery.disableAnimationsOf(context)) _controller.forward();
  }

  void _release() {
    if (_controller.isDismissed) return;
    _controller.forward().then((_) {
      if (mounted) _controller.reverse();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _press(),
        onTapUp: (_) => _release(),
        onTapCancel: _release,
        onTap: widget.onTap,
        child: ScaleTransition(scale: _scale, child: widget.child),
      );
}
