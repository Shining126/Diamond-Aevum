import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/state/app_settings_controller.dart';
import '../../core/state/finance_controller.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/skeleton.dart';
import '../../core/widgets/stage_badge.dart';
import '../../core/widgets/diamond_aevum_logo.dart';
import '../../core/widgets/user_avatar.dart';
import '../../l10n/app_localizations.dart';
import 'widgets/availability_card.dart';
import 'widgets/payday_card.dart';
import 'widgets/recent_categories_card.dart';
import 'widgets/today_agenda_card.dart';

/// Central **Home** tab:
/// high-contrast editorial hub displaying active cycle availability, payday
/// countdown, previous-cycle balance comparison (shown exclusively when prior
/// cycle transactions exist), today's synced agenda, and recent transactions.
class HomeTab extends StatelessWidget {
  const HomeTab({
    super.key,
    required this.settings,
    required this.finance,
    required this.onNavigateToTab,
  });

  final AppSettingsController settings;
  final FinanceController finance;
  final ValueChanged<int> onNavigateToTab;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();

    final DateTime now = DateTime.now();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 124),
      children: <Widget>[
        // Top editorial bar: app emblem on the left and user avatar on the right.
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            const DiamondAevumLogo(size: 36, showSurfaceTile: true),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                StageBadge(debug: settings.debugMode),
                GestureDetector(
                  onTap: () => onNavigateToTab(4),
                  child: UserAvatar(settings: settings, size: 36),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 22),

        // Personalized greeting header
        EditorialEyebrow(DateFormat.MMMMEEEEd(localeName).format(now)),
        const SizedBox(height: 4),
        Text(
          l10n.homeGreeting(settings.displayName),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textTheme.headlineMedium?.copyWith(
            fontSize: 30,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.9,
          ),
        ),
        const SizedBox(height: 18),

        PaydayCard(settings: settings, finance: finance),

        SkeletonSwap(
          loading: finance.isAwaitingData,
          skeleton: const SkeletonTotalCard(),
          child: AvailabilityCard(
            settings: settings,
            finance: finance,
            now: now,
          ),
        ),

        // Today's Agenda (local events + synchronized device calendars)
        AppleSectionHeader(
          title: l10n.homeTodayAgenda,
          trailing: GestureDetector(
            onTap: () => onNavigateToTab(3),
            child: Text(
              l10n.homeSeeAll,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
        TodayAgendaCard(
          settings: settings,
          finance: finance,
          now: now,
          onOpenCalendar: () => onNavigateToTab(3),
        ),

        // Categories used last
        AppleSectionHeader(
          title: l10n.homeRecentCategories,
          trailing: GestureDetector(
            onTap: () => onNavigateToTab(0),
            child: Text(
              l10n.homeSeeAll,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
        SkeletonSwap(
          loading: finance.isAwaitingData,
          skeleton: const SkeletonListCard(),
          child: RecentCategoriesCard(
            settings: settings,
            finance: finance,
            now: now,
            onOpenFinance: () => onNavigateToTab(0),
          ),
        ),
      ],
    );
  }
}
