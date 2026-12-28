import 'package:material_ui/material_ui.dart';

/// Wizard progress split into one segment per step. Completed segments are
/// full, and the current one fills up as the page opens.
class StepProgressBar extends StatelessWidget {
  const StepProgressBar({
    super.key,
    required this.step,
    required this.totalSteps,
  });

  final int step;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Semantics(
      container: true,
      value: '$step / $totalSteps',
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: step.toDouble()),
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 420),
        curve: Curves.easeInOutCubic,
        builder: (BuildContext context, double position, _) => Row(
          children: <Widget>[
            for (int i = 0; i < totalSteps; i++) ...<Widget>[
              if (i > 0) const SizedBox(width: 4),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: (position - i).clamp(0.0, 1.0),
                    minHeight: 4,
                    backgroundColor: scheme.surfaceContainerHigh,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
