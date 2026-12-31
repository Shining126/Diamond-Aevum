import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../icons/pixii_icons.dart';
import 'apple_surface.dart';

/// A page of short texts, each with its title in a card.
class NotesPage extends StatelessWidget {
  const NotesPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.notes,
    this.footer,
  });

  final String title;
  final String subtitle;
  final List<({String title, String body})> notes;

  /// After the last note.
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: PremiumBackdrop(
        child: SafeArea(
          bottom: false,
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              16,
              12,
              16,
              24 + MediaQuery.paddingOf(context).bottom,
            ),
            children: <Widget>[
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  tooltip: l10n.commonBack,
                  icon: Icon(PixiiIcons.arrowLeft, size: 20),
                  style: IconButton.styleFrom(
                    backgroundColor: scheme.surfaceContainerHigh,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                title,
                style: textTheme.headlineSmall?.copyWith(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.7,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 18),
              for (final ({String title, String body}) note
                  in notes) ...<Widget>[
                AppleGroupedCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text(
                        note.title,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        note.body,
                        style: textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
              ?footer,
            ],
          ),
        ),
      ),
    );
  }
}
