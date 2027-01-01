import 'package:material_ui/material_ui.dart';

import 'apple_surface.dart';
import 'motion.dart';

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

/// Shows [skeleton] while [loading], then fades to [child] in its place.
class SkeletonSwap extends StatelessWidget {
  const SkeletonSwap({
    super.key,
    required this.loading,
    required this.skeleton,
    required this.child,
  });

  final bool loading;
  final Widget skeleton;
  final Widget child;

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
        duration: motionDuration(context, 260),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        layoutBuilder: (Widget? current, List<Widget> previous) => Stack(
          alignment: Alignment.topCenter,
          children: <Widget>[...previous, ?current],
        ),
        child: KeyedSubtree(
          key: ValueKey<bool>(loading),
          child: loading ? skeleton : child,
        ),
      );
}

enum SkeletonChart { none, columns, donut }

/// Card of a total: its name, the amount, two figures and maybe a chart.
class SkeletonTotalCard extends StatelessWidget {
  const SkeletonTotalCard({super.key, this.chart = SkeletonChart.none});

  final SkeletonChart chart;

  @override
  Widget build(BuildContext context) => AppleGroupedCard(
        padding: const EdgeInsets.all(22),
        child: SkeletonShimmer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              if (chart == SkeletonChart.donut) ...<Widget>[
                Center(
                  child: Container(
                    width: 230,
                    height: 230,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 42),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
              ] else ...const <Widget>[
                SkeletonBlock(width: 120, height: 10, radius: 5),
                SizedBox(height: 18),
                SkeletonBlock(width: 170, height: 32),
                SizedBox(height: 20),
              ],
              // As tall as the card it stands for, so nothing jumps.
              if (chart == SkeletonChart.none) ...const <Widget>[
                SkeletonBlock(width: double.infinity, height: 72, radius: 16),
                SizedBox(height: 29),
                SkeletonBlock(width: 160, height: 14),
              ] else
                const Row(
                  children: <Widget>[
                    Expanded(child: SkeletonBlock(height: 50, radius: 16)),
                    SizedBox(width: 10),
                    Expanded(child: SkeletonBlock(height: 50, radius: 16)),
                  ],
                ),
              if (chart == SkeletonChart.columns) ...<Widget>[
                const SizedBox(height: 24),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: <Widget>[
                    for (final double height in const <double>[70, 130, 95, 150, 60])
                      SkeletonBlock(width: 26, height: height),
                  ],
                ),
              ],
            ],
          ),
        ),
      );
}

/// Card of a list: an icon, two lines and an amount for each row.
class SkeletonListCard extends StatelessWidget {
  const SkeletonListCard({super.key, this.rows = 3});

  final int rows;

  @override
  Widget build(BuildContext context) => AppleGroupedCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: SkeletonShimmer(
          child: Column(
            children: <Widget>[
              for (int i = 0; i < rows; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: <Widget>[
                      const SkeletonBlock(width: 36, height: 36, radius: 11),
                      const SizedBox(width: 13),
                      Expanded(
                        child: FractionallySizedBox(
                          alignment: AlignmentDirectional.centerStart,
                          widthFactor: i.isEven ? 0.75 : 0.55,
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              SkeletonBlock(height: 13),
                              SizedBox(height: 7),
                              SkeletonBlock(width: 64, height: 9, radius: 5),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const SkeletonBlock(width: 62, height: 13),
                    ],
                  ),
                ),
            ],
          ),
        ),
      );
}
