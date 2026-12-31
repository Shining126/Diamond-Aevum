import 'package:material_ui/material_ui.dart';

import '../../../core/state/app_settings_controller.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';

/// A row of a section, with the words that find it in the search.
typedef SettingsRow = ({
  List<String?> keywords,
  Widget Function(bool showDivider) builder,
});

/// What every section of the Settings needs: the controllers, the texts and the
/// colours, and the search that decides which rows are shown.
class SettingsPage {
  SettingsPage({
    required this.context,
    required this.settings,
    required this.finance,
    required String query,
  }) : _query = normalizeSearchText(query.trim());

  final BuildContext context;
  final AppSettingsController settings;
  final FinanceController finance;
  final String _query;

  late final AppLocalizations l10n = AppLocalizations.of(context);
  late final ColorScheme scheme = Theme.of(context).colorScheme;
  late final TextTheme textTheme = Theme.of(context).textTheme;

  bool get searching => _query.isNotEmpty;

  /// Whether one of [fields] contains the search. Always, without a search.
  bool matches(List<String?> fields) =>
      !searching ||
      fields.any(
        (String? f) => f != null && normalizeSearchText(f).contains(_query),
      );

  /// A titled card with the rows found: all of them if the title itself matches,
  /// nothing at all if there are none.
  List<Widget> section({
    required String title,
    required List<SettingsRow> rows,
  }) {
    final bool all = matches(<String?>[title]);
    final List<SettingsRow> visible = <SettingsRow>[
      for (final SettingsRow row in rows)
        if (all || matches(row.keywords)) row,
    ];
    if (visible.isEmpty) return const <Widget>[];
    return <Widget>[
      AppleSectionHeader(title: title),
      AppleGroupedCard(
        padding: EdgeInsets.zero,
        child: Column(
          children: <Widget>[
            for (final SettingsRow row in visible)
              row.builder(row != visible.last),
          ],
        ),
      ),
    ];
  }
}
