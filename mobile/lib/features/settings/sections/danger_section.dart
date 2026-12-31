import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/services/local_data_eraser.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';
import '../../security/app_lock_screen.dart';
import '../widgets/data_erase_overlay.dart';
import 'settings_page.dart';

/// What cannot be undone, always last.
List<Widget> dangerSection(SettingsPage page) {
  final BuildContext context = page.context;
  final AppLocalizations l10n = page.l10n;
  final ColorScheme scheme = page.scheme;
  final AppSettingsController settings = page.settings;
  final FinanceController finance = page.finance;

  return page.section(
    title: l10n.settingsSectionDanger,
    rows: <SettingsRow>[
      (
        keywords: <String?>[l10n.eraseRowTitle, l10n.eraseRowSub],
        builder: (bool div) => AppleListRow(
          icon: PixiiIcons.delete,
          iconColor: AppTheme.expenseColor(scheme.brightness),
          title: l10n.eraseRowTitle,
          subtitle: l10n.eraseRowSub,
          onTap: () => _eraseAllData(context, settings, finance),
          showDivider: div,
        ),
      ),
    ],
  );
}

Future<bool> _confirmErase({
  required BuildContext context,
  required String title,
  required String body,
  required String action,
}) async {
  final bool? confirmed = await showDialog<bool>(
    context: context,
    builder: (BuildContext dialogCtx) => AlertDialog(
      title: Text(title),
      content: SingleChildScrollView(child: Text(body)),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(dialogCtx).pop(false),
          child: Text(AppLocalizations.of(dialogCtx).commonCancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogCtx).pop(true),
          style: TextButton.styleFrom(
            foregroundColor: AppTheme.expenseColor(
              Theme.of(dialogCtx).brightness,
            ),
          ),
          child: Text(action),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}

/// Two confirmations, plus the passcode when one is set.
Future<void> _eraseAllData(
  BuildContext context,
  AppSettingsController settings,
  FinanceController finance,
) async {
  final AppLocalizations l10n = AppLocalizations.of(context);
  final bool wantsErase = await _confirmErase(
    context: context,
    title: l10n.eraseConfirmTitle,
    body: l10n.eraseConfirmBody,
    action: l10n.commonContinue,
  );
  if (!wantsErase || !context.mounted) return;
  if (settings.hasPasscode) {
    final bool verified = await showPasscodeVerifySheet(
      context: context,
      settings: settings,
      titleOverride: l10n.eraseVerifyTitle,
    );
    if (!verified || !context.mounted) return;
  }
  final bool confirmed = await _confirmErase(
    context: context,
    title: l10n.eraseFinalTitle,
    body: l10n.eraseFinalBody,
    action: l10n.eraseFinalAction,
  );
  if (!confirmed) return;
  Future<void> erase() =>
      LocalDataEraser.eraseAll(settings: settings, finance: finance);
  final DataEraseOverlayState? animation = context.mounted
      ? DataEraseOverlay.maybeOf(context)
      : null;
  await (animation == null ? erase() : animation.play(erase));
}
