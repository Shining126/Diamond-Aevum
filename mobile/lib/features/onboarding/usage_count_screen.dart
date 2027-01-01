import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/services/site_service.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/widgets/apple_surface.dart';
import '../../l10n/app_localizations.dart';

/// Asks once whether this installation can be counted, for those who completed
/// the setup before the question was part of it.
class UsageCountScreen extends StatelessWidget {
  const UsageCountScreen({super.key, required this.settings});

  final AppSettingsController settings;

  Future<void> _choose(bool allowed) async {
    await settings.setUsageCounting(allowed);
    await SiteService.countUsage(settings);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PremiumBackdrop(
        child: SafeArea(
          child: Column(
            children: <Widget>[
              const Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(22, 40, 22, 20),
                  child: UsageCountExplanation(),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 8, 22, 18),
                child: UsageCountButtons(onChosen: _choose),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// What the count is for, what is sent and what is not.
class UsageCountExplanation extends StatelessWidget {
  const UsageCountExplanation({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        EditorialEyebrow('${l10n.usageRowTitle} · ${l10n.commonOptional}'),
        const SizedBox(height: 6),
        Text(
          l10n.usageStepTitle,
          style: textTheme.headlineSmall?.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.usageStepSubtitle,
          style: textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 28),
        AppleGroupedCard(
          child: Column(
            children: <Widget>[
              _Point(
                icon: PixiiIcons.checkCircle,
                title: l10n.usageSentTitle,
                body: l10n.usageSentBody,
              ),
              const SizedBox(height: 18),
              _Point(
                icon: PixiiIcons.lockShield,
                title: l10n.usageNotSentTitle,
                body: l10n.usageNotSentBody,
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Text(
          l10n.usageChangeNote,
          textAlign: TextAlign.center,
          style: textTheme.bodySmall?.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
      ],
    );
  }
}

/// Yes and no, equally easy to choose.
class UsageCountButtons extends StatelessWidget {
  const UsageCountButtons({super.key, required this.onChosen});

  final ValueChanged<bool> onChosen;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    void choose(bool allowed) {
      HapticFeedback.selectionClick();
      onChosen(allowed);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        FilledButton(
          onPressed: () => choose(true),
          child: Text(l10n.usageAccept),
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () => choose(false),
          child: Text(l10n.usageDecline),
        ),
      ],
    );
  }
}

class _Point extends StatelessWidget {
  const _Point({required this.icon, required this.title, required this.body});

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(icon, size: 18, color: scheme.onSurface),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                body,
                style: TextStyle(
                  fontSize: 13.5,
                  height: 1.45,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
