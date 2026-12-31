import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/services/native_file_service.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/notes_page.dart';
import '../../l10n/app_localizations.dart';

/// In-app **Privacy & legal notes**, mirroring `PRIVACY_POLICY.md`.
class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return NotesPage(
      title: l10n.legalRowTitle,
      subtitle: l10n.legalUpdated,
      notes: <({String title, String body})>[
        (title: l10n.legalStorageTitle, body: l10n.legalStorageBody),
        (title: l10n.legalNetworkTitle, body: l10n.legalNetworkBody),
        (title: l10n.legalPermissionsTitle, body: l10n.legalPermissionsBody),
        (title: l10n.legalRightsTitle, body: l10n.legalRightsBody),
        (title: l10n.legalFinanceTitle, body: l10n.legalFinanceBody),
        (title: l10n.legalReceiptsTitle, body: l10n.legalReceiptsBody),
        (title: l10n.legalTrademarksTitle, body: l10n.legalTrademarksBody),
        (title: l10n.legalContactTitle, body: l10n.legalContactBody),
      ],
      footer: AppleGroupedCard(
        padding: EdgeInsets.zero,
        child: AppleListRow(
          icon: PixiiIcons.link,
          iconColor: scheme.onSurface,
          useMonochromeIcon: true,
          title: l10n.legalContactLink,
          onTap: () => NativeFileService.openExternalUrl(
            'https://github.com/Shining126/Diamond-Aevum',
          ),
        ),
      ),
    );
  }
}
