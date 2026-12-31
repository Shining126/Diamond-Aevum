import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/widgets/adaptive_date_picker.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../core/widgets/user_avatar.dart';
import '../../../l10n/app_localizations.dart';
import '../../profile/avatar_picker_sheet.dart';
import 'settings_page.dart';

/// The person: photo, name and email.
List<Widget> profileSection(SettingsPage page) {
  final BuildContext context = page.context;
  final AppLocalizations l10n = page.l10n;
  final ColorScheme scheme = page.scheme;
  final TextTheme textTheme = page.textTheme;
  final AppSettingsController settings = page.settings;

  final String profileDisplayName = settings.fullName.isNotEmpty
      ? settings.fullName
      : settings.displayName;
  if (!page.matches(<String?>[
    l10n.settingsSectionProfile,
    profileDisplayName,
    settings.email,
    l10n.settingsEditProfile,
    l10n.avatarPickerTitle,
  ])) {
    return const <Widget>[];
  }
  return <Widget>[
    AppleSectionHeader(title: l10n.settingsSectionProfile),
    AppleGroupedCard(
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: () => _showProfileSheet(context, settings),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: <Widget>[
              GestureDetector(
                onTap: () =>
                    showAvatarPickerSheet(context: context, settings: settings),
                child: UserAvatar(settings: settings, size: 50),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    HighlightedText(
                      profileDisplayName,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (settings.email.isNotEmpty)
                      HighlightedText(
                        settings.email,
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              Icon(
                PixiiIcons.chevronRight,
                size: 16,
                color: scheme.onSurfaceVariant.withValues(alpha: 0.65),
              ),
            ],
          ),
        ),
      ),
    ),
  ];
}

Future<void> _showProfileSheet(
  BuildContext context,
  AppSettingsController settings,
) async {
  final AppLocalizations l10n = AppLocalizations.of(context);
  final TextEditingController firstCtrl = TextEditingController(
    text: settings.firstName,
  );
  final TextEditingController lastCtrl = TextEditingController(
    text: settings.lastName,
  );
  final TextEditingController emailCtrl = TextEditingController(
    text: settings.email,
  );
  DateTime? birth = settings.birthDate;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (BuildContext sheetCtx) {
      final ColorScheme scheme = Theme.of(sheetCtx).colorScheme;
      final TextTheme textTheme = Theme.of(sheetCtx).textTheme;
      final String localeName = Localizations.localeOf(sheetCtx)
          .toLanguageTag();

      return StatefulBuilder(
        builder: (BuildContext ctx, StateSetter setLocal) {
          return Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 4,
              bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  EditorialEyebrow(l10n.settingsSectionProfile),
                  const SizedBox(height: 4),
                  Text(
                    l10n.settingsEditProfile,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: GestureDetector(
                      onTap: () async {
                        await showAvatarPickerSheet(
                          context: ctx,
                          settings: settings,
                        );
                        setLocal(() {});
                      },
                      child: Column(
                        children: <Widget>[
                          UserAvatar(settings: settings, size: 70),
                          const SizedBox(height: 6),
                          Text(
                            l10n.avatarChangePhoto,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: scheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    l10n.wizardFirstName,
                    style: textTheme.labelMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: firstCtrl,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(
                      hintText: l10n.wizardFirstNameHint,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l10n.wizardLastName,
                    style: textTheme.labelMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: lastCtrl,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(
                      hintText: l10n.wizardLastNameHint,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    '${l10n.wizardEmail} · ${l10n.commonOptional}',
                    style: textTheme.labelMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  AutofillGroup(
                    child: TextField(
                      controller: emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      autofillHints: const <String>[AutofillHints.email],
                      autocorrect: false,
                      enableSuggestions: false,
                      textInputAction: TextInputAction.done,
                      decoration: InputDecoration(
                        hintText: l10n.wizardEmailHint,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l10n.wizardBirthDate,
                    style: textTheme.labelMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  AppleGroupedCard(
                    tintSoft: true,
                    padding: EdgeInsets.zero,
                    child: AppleListRow(
                      icon: PixiiIcons.cake,
                      iconColor: scheme.onSurface,
                      useMonochromeIcon: true,
                      title: birth != null
                          ? DateFormat.yMMMd(localeName).format(birth!)
                          : l10n.wizardBirthDateSelect,
                      onTap: () async {
                        final DateTime now = DateTime.now();
                        final DateTime? picked = await showAdaptiveDatePicker(
                          context: ctx,
                          initialDate: birth ?? DateTime(now.year - 25),
                          firstDate: DateTime(1920),
                          lastDate: now,
                        );
                        if (picked != null) {
                          setLocal(() => birth = picked);
                        }
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: () async {
                      await settings.updateProfile(
                        firstName: firstCtrl.text,
                        lastName: lastCtrl.text,
                        email: emailCtrl.text,
                        birthDate: birth,
                      );
                      if (sheetCtx.mounted) Navigator.of(sheetCtx).pop();
                    },
                    child: Text(l10n.commonSave),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
