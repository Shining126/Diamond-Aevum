import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/services/native_file_service.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/notes_page.dart';
import '../../l10n/app_localizations.dart';

/// How the data is handled, mirroring the first part of `PRIVACY_POLICY.md`.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return NotesPage(
      title: l10n.privacyRowTitle,
      subtitle: l10n.legalUpdated,
      notes: <({String title, String body})>[
        (title: l10n.legalStorageTitle, body: l10n.legalStorageBody),
        (title: l10n.legalNetworkTitle, body: l10n.legalNetworkBody),
        (title: l10n.legalPermissionsTitle, body: l10n.legalPermissionsBody),
        (title: l10n.legalRightsTitle, body: l10n.legalRightsBody),
        (title: l10n.legalContactTitle, body: l10n.legalContactBody),
      ],
      footer: const _ProjectLink(),
    );
  }
}

/// What the app is not responsible for, mirroring the legal notes of
/// `PRIVACY_POLICY.md`.
class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return NotesPage(
      title: l10n.legalNotesRowTitle,
      subtitle: l10n.legalUpdated,
      notes: <({String title, String body})>[
        (title: l10n.legalFinanceTitle, body: l10n.legalFinanceBody),
        (title: l10n.legalReceiptsTitle, body: l10n.legalReceiptsBody),
        (title: l10n.legalTrademarksTitle, body: l10n.legalTrademarksBody),
      ],
      footer: const _ProjectLink(),
    );
  }
}

class _ProjectLink extends StatelessWidget {
  const _ProjectLink();

  @override
  Widget build(BuildContext context) {
    return AppleGroupedCard(
      padding: EdgeInsets.zero,
      child: AppleListRow(
        icon: PixiiIcons.link,
        iconColor: Theme.of(context).colorScheme.onSurface,
        useMonochromeIcon: true,
        title: AppLocalizations.of(context).legalContactLink,
        onTap: () => NativeFileService.openExternalUrl(
          'https://github.com/Shining126/Diamond-Aevum',
        ),
      ),
    );
  }
}
