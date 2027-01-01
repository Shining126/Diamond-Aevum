import 'package:material_ui/material_ui.dart';

import '../../../core/config/site.dart';
import '../../../core/icons/pixii_icons.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';
import '../feedback_screen.dart';
import 'settings_page.dart';

/// Writing to the developer.
List<Widget> feedbackSection(SettingsPage page) {
  final AppLocalizations l10n = page.l10n;

  return page.section(
    title: l10n.settingsSectionFeedback,
    rows: <SettingsRow>[
      (
        keywords: <String?>[
          l10n.feedbackRowTitle,
          l10n.feedbackRowSub,
          'Feedback',
          'Bug',
        ],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.mail,
          iconColor: page.scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.feedbackRowTitle,
          subtitle: l10n.feedbackRowSub,
          onTap: () => Navigator.of(page.context, rootNavigator: true).push(
            MaterialPageRoute<void>(builder: (_) => const FeedbackScreen()),
          ),
          showDivider: div,
        ),
      ),
      (
        keywords: <String?>[Site.email, l10n.emailRowSub, 'Email'],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.link,
          iconColor: page.scheme.onSurface,
          useMonochromeIcon: true,
          title: Site.email,
          subtitle: l10n.emailRowSub,
          onTap: () => writeToDeveloper(page.context),
          showDivider: div,
        ),
      ),
    ],
  );
}
