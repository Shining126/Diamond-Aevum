import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/ai_provider_icons.dart';
import '../../../core/widgets/success_check.dart';
import '../../../l10n/app_localizations.dart';

/// Outcome of the small request that tells whether an API key works.
enum KeyCheckStatus {
  checking,
  working,

  /// Accepted by Google, but the free quota is used up for now.
  quota,
  rejected,

  /// No answer: the key may well be fine.
  unreachable;

  static KeyCheckStatus fromErrorCode(String? code) => switch (code) {
        null => KeyCheckStatus.working,
        'quota' => KeyCheckStatus.quota,
        'invalid_key' => KeyCheckStatus.rejected,
        _ => KeyCheckStatus.unreachable,
      };

  bool get accepted =>
      this == KeyCheckStatus.working || this == KeyCheckStatus.quota;
}

/// Animated check of a Gemini key: a ring spins around the logo, then becomes
/// a tick that draws itself or a cross that shakes.
class KeyCheckView extends StatelessWidget {
  const KeyCheckView({super.key, required this.status, this.detail});

  final KeyCheckStatus status;

  /// Google's own explanation of a refusal.
  final String? detail;

  static const double _size = 112;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    final (String title, String body) = switch (status) {
      KeyCheckStatus.checking => (
          l10n.aiKeyCheckingTitle,
          l10n.aiKeyCheckingBody,
        ),
      KeyCheckStatus.working => (
          l10n.aiKeyWorkingTitle,
          l10n.aiKeyWorkingBody,
        ),
      KeyCheckStatus.quota => (l10n.aiKeyQuotaTitle, l10n.aiKeyQuotaBody),
      KeyCheckStatus.rejected => (
          l10n.aiKeyRejectedTitle,
          l10n.aiKeyRejectedBody,
        ),
      KeyCheckStatus.unreachable => (
          l10n.aiKeyUnreachableTitle,
          l10n.aiKeyUnreachableBody,
        ),
    };

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
        child: Semantics(
          liveRegion: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox.square(
                dimension: _size,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 260),
                  child: switch (status) {
                    KeyCheckStatus.checking => const _SpinningLogo(size: _size),
                    KeyCheckStatus.working ||
                    KeyCheckStatus.quota =>
                      const SuccessCheck(size: _size),
                    KeyCheckStatus.rejected ||
                    KeyCheckStatus.unreachable =>
                      _FailureCross(
                        size: _size,
                        color: status == KeyCheckStatus.rejected
                            ? AppTheme.expenseColor(scheme.brightness)
                            : AppTheme.paydayAmber,
                        mark: scheme.surfaceContainerLowest,
                      ),
                  },
                ),
              ),
              const SizedBox(height: 28),
              Text(
                title,
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.6,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                body,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                  height: 1.45,
                ),
              ),
              if (!status.accepted && detail != null) ...<Widget>[
                const SizedBox(height: 14),
                Text(
                  'Google: $detail',
                  textAlign: TextAlign.center,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SpinningLogo extends StatefulWidget {
  const _SpinningLogo({required this.size});

  final double size;

  @override
  State<_SpinningLogo> createState() => _SpinningLogoState();
}

class _SpinningLogoState extends State<_SpinningLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat();

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        RotationTransition(
          turns: _spin,
          child: CustomPaint(
            size: Size.square(widget.size),
            painter: _RingPainter(
              color: scheme.primary,
              track: scheme.surfaceContainerHigh,
            ),
          ),
        ),
        ScaleTransition(
          scale: Tween<double>(begin: 0.9, end: 1.06).animate(
            CurvedAnimation(parent: _spin, curve: const _Breath()),
          ),
          child: AiProviderIcon(
            provider: AiProviderKind.gemini,
            size: widget.size * 0.4,
          ),
        ),
      ],
    );
  }
}

/// Goes up and back within one turn, so the loop has no jump.
class _Breath extends Curve {
  const _Breath();

  @override
  double transformInternal(double t) => (1 - math.cos(2 * math.pi * t)) / 2;
}

class _RingPainter extends CustomPainter {
  const _RingPainter({required this.color, required this.track});

  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    const double stroke = 5;
    final Rect rect = (Offset.zero & size).deflate(stroke / 2);
    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, 2 * math.pi, false, paint..color = track);
    canvas.drawArc(rect, 0, math.pi * 0.55, false, paint..color = color);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.color != color || old.track != track;
}

class _FailureCross extends StatelessWidget {
  const _FailureCross({
    required this.size,
    required this.color,
    required this.mark,
  });

  final double size;
  final Color color;
  final Color mark;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 620),
      builder: (_, double t, Widget? child) => Transform.translate(
        offset: Offset(math.sin(t * math.pi * 6) * 9 * (1 - t), 0),
        child: Transform.scale(
          scale: const Interval(0, 0.45, curve: Curves.easeOutBack)
              .transform(t),
          child: child,
        ),
      ),
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Icon(Icons.close_rounded, size: size * 0.56, color: mark),
      ),
    );
  }
}
