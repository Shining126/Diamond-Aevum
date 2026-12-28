import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/services/native_file_service.dart';
import '../../core/widgets/apple_surface.dart';
import '../../l10n/app_localizations.dart';

/// In-app **Privacy & legal notes**, mirroring `PRIVACY_POLICY.md`.
class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final List<({String title, String body})> notes =
        <({String title, String body})>[
      (title: l10n.legalStorageTitle, body: l10n.legalStorageBody),
      (title: l10n.legalNetworkTitle, body: l10n.legalNetworkBody),
      (title: l10n.legalPermissionsTitle, body: l10n.legalPermissionsBody),
      (title: l10n.legalRightsTitle, body: l10n.legalRightsBody),
      (title: l10n.legalFinanceTitle, body: l10n.legalFinanceBody),
      (title: l10n.legalReceiptsTitle, body: l10n.legalReceiptsBody),
      (title: l10n.legalTrademarksTitle, body: l10n.legalTrademarksBody),
      (title: l10n.legalContactTitle, body: l10n.legalContactBody),
    ];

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
                l10n.legalRowTitle,
                style: textTheme.headlineSmall?.copyWith(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.7,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.legalUpdated,
                style: textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 18),
              for (final ({String title, String body}) note in notes) ...<Widget>[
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
              AppleGroupedCard(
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
            ],
          ),
        ),
      ),
    );
  }
}
