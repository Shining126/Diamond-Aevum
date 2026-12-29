import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../theme/app_theme.dart';

/// BETA in the color of the current theme, with an explanation on tap: this is
/// not the final version. Debug mode replaces it with an amber DEBUG.
class StageBadge extends StatelessWidget {
  const StageBadge({super.key, required this.debug});

  final bool debug;

  void _explain(BuildContext context) {
    HapticFeedback.selectionClick();
    final AppLocalizations l10n = AppLocalizations.of(context);
    showDialog<void>(
      context: context,
      builder: (BuildContext ctx) => AlertDialog(
        title: Text(l10n.betaDialogTitle),
        content: Text(l10n.betaDialogBody),
        actions: <Widget>[
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.commonOk),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color color =
        debug ? AppTheme.paydayAmber : Theme.of(context).colorScheme.primary;
    return Semantics(
      button: !debug,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: debug ? null : () => _explain(context),
        child: Padding(
          // Larger tap area than the badge itself.
          padding: const EdgeInsets.all(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              debug ? 'DEBUG' : 'BETA',
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
                color: color,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
