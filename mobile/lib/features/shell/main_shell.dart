import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/state/finance_controller.dart';
import '../../core/widgets/apple_surface.dart';
import '../../l10n/app_localizations.dart';
import '../budget/budget_tab.dart';
import '../calendar/calendar_tab.dart';
import '../finance/finance_tab.dart';
import '../home/home_tab.dart';
import '../settings/settings_tab.dart';
import 'widgets/floating_nav_bar.dart';
import 'widgets/native_ios_tab_bar.dart';

/// Shell principale **Diamond-Aevum v0.0.3**:
/// `[ Finanza | Budget | HOME (centro) | Calendario | Impostazioni ]`
class MainShell extends StatefulWidget {
  const MainShell({
    super.key,
    required this.settings,
    required this.finance,
  });

  final AppSettingsController settings;
  final FinanceController finance;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  /// Indice 2 = **Home** (al centro).
  int _selectedIndex = 2;

  /// Offset ciclo stipendio sincronizzato tra Finanza e Budget (0 = ciclo corrente).
  int _cycleOffset = 0;

  void _selectTab(int index) {
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);
  }

  Future<void> _quickAddEventToday(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final TextEditingController titleCtrl = TextEditingController();
    final TextEditingController timeCtrl = TextEditingController();

    await showDialog<void>(
      context: context,
      builder: (BuildContext dialogCtx) {
        return AlertDialog(
          title: Text(l10n.calendarAddEvent),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              TextField(
                controller: titleCtrl,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: l10n.calendarEventTitle,
                  hintText: l10n.calendarEventTitleHint,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: timeCtrl,
                decoration: InputDecoration(
                  labelText: '${l10n.calendarEventTime} (${l10n.commonOptional})',
                  hintText: '18:00',
                  prefixIcon: Icon(PixiiIcons.clock, size: 18),
                ),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogCtx).pop(),
              child: Text(l10n.commonCancel),
            ),
            FilledButton(
              onPressed: () async {
                final String title = titleCtrl.text.trim();
                if (title.isEmpty) return;
                await widget.finance.addEvent(
                  title: title,
                  date: DateTime.now(),
                  timeLabel: timeCtrl.text,
                );
                if (dialogCtx.mounted) Navigator.of(dialogCtx).pop();
              },
              child: Text(l10n.commonSave),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    final List<FloatingNavItem> navItems = <FloatingNavItem>[
      FloatingNavItem(
        label: l10n.navFinance,
        icon: PixiiIcons.finance,
        selectedIcon: PixiiIcons.financeFill,
      ),
      FloatingNavItem(
        label: l10n.navBudget,
        icon: PixiiIcons.budget,
        selectedIcon: PixiiIcons.budgetFill,
      ),
      FloatingNavItem(
        label: l10n.navHome,
        icon: PixiiIcons.home,
        selectedIcon: PixiiIcons.homeFill,
        isCenterHighlight: true,
      ),
      FloatingNavItem(
        label: l10n.navCalendar,
        icon: PixiiIcons.calendar,
        selectedIcon: PixiiIcons.calendarFill,
      ),
      FloatingNavItem(
        label: l10n.navSettings,
        icon: PixiiIcons.settings,
        selectedIcon: PixiiIcons.settingsFill,
      ),
    ];

    final bool useNativeIosTabBar =
        !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

    final List<NativeIosTabItem> iosNavItems = <NativeIosTabItem>[
      NativeIosTabItem(
        label: l10n.navFinance,
        sfSymbol: 'chart.bar',
        selectedSfSymbol: 'chart.bar.fill',
      ),
      NativeIosTabItem(
        label: l10n.navBudget,
        sfSymbol: 'chart.pie',
        selectedSfSymbol: 'chart.pie.fill',
      ),
      NativeIosTabItem(
        label: l10n.navHome,
        sfSymbol: 'house',
        selectedSfSymbol: 'house.fill',
      ),
      NativeIosTabItem(
        label: l10n.navCalendar,
        sfSymbol: 'calendar',
        selectedSfSymbol: 'calendar',
      ),
      NativeIosTabItem(
        label: l10n.navSettings,
        sfSymbol: 'gearshape',
        selectedSfSymbol: 'gearshape.fill',
      ),
    ];

    return AnimatedBuilder(
      animation: widget.finance,
      builder: (BuildContext context, Widget? _) {
        final List<Widget> pages = <Widget>[
          FinanceTab(
            settings: widget.settings,
            finance: widget.finance,
            cycleOffset: _cycleOffset,
            onCycleOffsetChanged: (int v) => setState(() => _cycleOffset = v),
          ),
          BudgetTab(
            settings: widget.settings,
            finance: widget.finance,
            cycleOffset: _cycleOffset,
            onCycleOffsetChanged: (int v) => setState(() => _cycleOffset = v),
          ),
          HomeTab(
            settings: widget.settings,
            finance: widget.finance,
            onNavigateToTab: _selectTab,
            onQuickAddEvent: () => _quickAddEventToday(context),
          ),
          CalendarTab(
            settings: widget.settings,
            finance: widget.finance,
          ),
          SettingsTab(
            settings: widget.settings,
            finance: widget.finance,
          ),
        ];

        return Scaffold(
          extendBody: true,
          body: PremiumBackdrop(
            child: SafeArea(
              bottom: false,
              child: IndexedStack(
                index: _selectedIndex,
                children: pages,
              ),
            ),
          ),
          bottomNavigationBar: useNativeIosTabBar
              ? NativeIosTabBar(
                  items: iosNavItems,
                  selectedIndex: _selectedIndex,
                  onSelect: _selectTab,
                )
              : FloatingPillNavBar(
                  items: navItems,
                  selectedIndex: _selectedIndex,
                  onSelect: _selectTab,
                ),
        );
      },
    );
  }
}
