import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/receipt_engine.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/receipt_engine_widgets.dart';
import '../../../l10n/app_localizations.dart';

/// Frame of the full-screen provider setup: back button and progress on top,
/// main actions at the bottom.
class ProviderSetupScaffold extends StatelessWidget {
  const ProviderSetupScaffold({
    super.key,
    required this.progress,
    required this.progressLabel,
    required this.onBack,
    required this.body,
    required this.actions,
  });

  final double progress;
  final String progressLabel;
  final VoidCallback onBack;
  final Widget body;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: PremiumBackdrop(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 20, 8),
                child: Row(
                  children: <Widget>[
                    IconButton(
                      onPressed: () {
                        HapticFeedback.selectionClick();
                        FocusScope.of(context).unfocus();
                        onBack();
                      },
                      tooltip: AppLocalizations.of(context).commonBack,
                      icon: Icon(PixiiIcons.arrowLeft, size: 20),
                      style: IconButton.styleFrom(
                        backgroundColor: scheme.surfaceContainerHigh,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 5,
                          backgroundColor: scheme.surfaceContainerHigh,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      progressLabel,
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: body,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 8,
                  children: actions,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Logo and title on top of a setup step.
class ProviderSetupHeader extends StatelessWidget {
  const ProviderSetupHeader({
    super.key,
    required this.engine,
    required this.eyebrow,
    required this.title,
  });

  final ReceiptScanEngine engine;
  final String eyebrow;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(14),
          ),
          child: ReceiptEngineIcon(engine: engine, size: 26),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              EditorialEyebrow(eyebrow),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.7,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
