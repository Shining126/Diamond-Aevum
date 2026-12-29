import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/finance_view.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';

IconData financeViewIcon(FinanceView view) => switch (view) {
      FinanceView.columns => CupertinoIcons.chart_bar,
      FinanceView.trend => PixiiIcons.finance,
      FinanceView.days => PixiiIcons.calendar,
      FinanceView.compact => PixiiIcons.checklist,
    };

/// Chooses the look of the Finance page.
Future<void> showFinanceViewSheet({
  required BuildContext context,
  required AppSettingsController settings,
}) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (BuildContext context) {
        final AppLocalizations l10n = AppLocalizations.of(context);
        final ColorScheme scheme = Theme.of(context).colorScheme;
        final Map<FinanceView, (String, String)> texts =
            <FinanceView, (String, String)>{
          FinanceView.columns: (
            l10n.financeViewColumns,
            l10n.financeViewColumnsSub,
          ),
          FinanceView.trend: (l10n.financeViewTrend, l10n.financeViewTrendSub),
          FinanceView.days: (l10n.financeViewDays, l10n.financeViewDaysSub),
          FinanceView.compact: (
            l10n.financeViewCompact,
            l10n.financeViewCompactSub,
          ),
        };
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.financeViewTitle,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.5,
                      ),
                ),
                const SizedBox(height: 14),
                AppleGroupedCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: <Widget>[
                      for (final FinanceView v in FinanceView.values)
                        Semantics(
                          selected: v == settings.financeView,
                          child: AppleListRow(
                            icon: financeViewIcon(v),
                            iconColor: scheme.onSurface,
                            useMonochromeIcon: true,
                            title: texts[v]!.$1,
                            subtitle: texts[v]!.$2,
                            showDivider: v != FinanceView.values.last,
                            trailing: v == settings.financeView
                                ? Icon(
                                    PixiiIcons.check,
                                    size: 18,
                                    color: scheme.primary,
                                  )
                                : const SizedBox.shrink(),
                            onTap: () {
                              HapticFeedback.selectionClick();
                              settings.setFinanceView(v);
                              Navigator.of(context).pop();
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
