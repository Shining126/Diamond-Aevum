import 'package:material_ui/material_ui.dart';

import '../../core/widgets/notes_page.dart';
import '../../l10n/app_localizations.dart';

/// What the app does, in a few words for people who have never used one.
class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return NotesPage(
      title: l10n.helpRowTitle,
      subtitle: l10n.helpRowSub,
      notes: <({String title, String body})>[
        (title: l10n.helpCycleTitle, body: l10n.helpCycleBody),
        (title: l10n.helpMoneyTitle, body: l10n.helpMoneyBody),
        (title: l10n.helpRecurringTitle, body: l10n.helpRecurringBody),
        (title: l10n.helpReceiptsTitle, body: l10n.helpReceiptsBody),
        (title: l10n.helpCalendarTitle, body: l10n.helpCalendarBody),
        (title: l10n.helpWidgetTitle, body: l10n.helpWidgetBody),
        (title: l10n.helpDataTitle, body: l10n.helpDataBody),
      ],
    );
  }
}
