import 'package:material_ui/material_ui.dart';

/// Light that crosses the [SkeletonBlock]s inside [child] while data loads.
/// It fades in with a small delay, so a quick load never makes it flash.
/// With less motion the blocks stay still.
class SkeletonShimmer extends StatefulWidget {
  const SkeletonShimmer({super.key, required this.child});

  final Widget child;

  @override
  State<SkeletonShimmer> createState() => _SkeletonShimmerState();
}

class _SkeletonShimmerState extends State<SkeletonShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
      _controller.value = 0;
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final Color base = scheme.onSurfaceVariant.withValues(alpha: 0.14);
    final Color light = scheme.onSurfaceVariant.withValues(alpha: 0.30);

    return ExcludeSemantics(
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: 1),
        duration: const Duration(milliseconds: 300),
        curve: const Interval(0.4, 1, curve: Curves.easeOutCubic),
        builder: (_, double opacity, Widget? child) =>
            Opacity(opacity: opacity, child: child),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (_, Widget? child) {
            // From fully outside on the left to fully outside on the right.
            final double x = -3 + 6 * _controller.value;
            return ShaderMask(
              blendMode: BlendMode.srcIn,
              shaderCallback: LinearGradient(
                begin: Alignment(x - 1, -0.2),
                end: Alignment(x + 1, 0.2),
                colors: <Color>[base, light, base],
              ).createShader,
              child: child,
            );
          },
          child: widget.child,
        ),
      ),
    );
  }
}

/// Placeholder for a text, an icon or a card. Coloured by [SkeletonShimmer].
class SkeletonBlock extends StatelessWidget {
  const SkeletonBlock({
    super.key,
    this.width,
    required this.height,
    this.radius = 8,
  });

  final double? width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(radius),
        ),
      );
}

/// One row of a list still on its way: a dot and a line of text.
class SkeletonRow extends StatelessWidget {
  const SkeletonRow({super.key});

  @override
  Widget build(BuildContext context) => const SkeletonShimmer(
        child: Row(
          children: <Widget>[
            SkeletonBlock(width: 17, height: 17, radius: 9),
            SizedBox(width: 10),
            Expanded(
              child: FractionallySizedBox(
                alignment: AlignmentDirectional.centerStart,
                widthFactor: 0.6,
                child: SkeletonBlock(height: 13),
              ),
            ),
          ],
        ),
      );
}
