import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../icons/pixii_icons.dart';
import '../models/app_languages.dart';
import '../state/app_settings_controller.dart';

/// Searchable list of the languages, with the one of the phone on top.
Future<void> showLanguagePicker({
  required BuildContext context,
  required AppSettingsController settings,
}) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _LanguagePicker(settings: settings),
    );

class _LanguagePicker extends StatefulWidget {
  const _LanguagePicker({required this.settings});

  final AppSettingsController settings;

  @override
  State<_LanguagePicker> createState() => _LanguagePickerState();
}

class _LanguagePickerState extends State<_LanguagePicker> {
  final TextEditingController _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _choose(String? code) async {
    HapticFeedback.selectionClick();
    await widget.settings.setLocaleCode(code);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String current = Localizations.localeOf(context).languageCode;
    final List<String> found = searchLanguages(_search.text, current);

    Widget row(String? code, String title, String? subtitle) {
      final bool selected = widget.settings.localeCode == code;
      return Semantics(
        selected: selected,
        child: ListTile(
          key: ValueKey<String>('language-${code ?? 'system'}'),
          contentPadding: const EdgeInsets.symmetric(horizontal: 4),
          title: Text(
            title,
            style: TextStyle(
              fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
            ),
          ),
          subtitle: subtitle == null
              ? null
              : Text(
                  subtitle,
                  style: TextStyle(color: scheme.onSurfaceVariant),
                ),
          trailing: selected
              ? Icon(PixiiIcons.check, size: 18, color: scheme.primary)
              : null,
          onTap: () => _choose(code),
        ),
      );
    }

    return FractionallySizedBox(
      heightFactor: 0.92,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              l10n.settingsLanguageRow,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _search,
              autocorrect: false,
              textInputAction: TextInputAction.search,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: l10n.languageSearchHint,
                prefixIcon: Icon(PixiiIcons.search, size: 18),
                suffixIcon: _search.text.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () => setState(_search.clear),
                        icon: Icon(PixiiIcons.close, size: 16),
                      ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: found.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(28),
                      child: Text(
                        l10n.languageSearchEmpty,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: scheme.onSurfaceVariant),
                      ),
                    )
                  : ListView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: const EdgeInsets.only(bottom: 24),
                      children: <Widget>[
                        if (_search.text.trim().isEmpty)
                          row(null, l10n.settingsLanguageSystem, null),
                        for (final String code in found)
                          row(
                            code,
                            kAppLanguages[code]!,
                            code == current
                                ? null
                                : languageNameIn(code, current),
                          ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
