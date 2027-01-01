import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/app_route_observer.dart';
import '../../core/icons/pixii_icons.dart';
import '../../core/services/home_widget_service.dart';
import '../../core/services/native_calendar_service.dart';
import '../../core/services/native_notifications_service.dart';
import '../../core/services/native_permissions_service.dart';
import '../../core/services/update_check_service.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/state/finance_controller.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/motion.dart';
import '../../l10n/app_localizations.dart';
import '../budget/budget_tab.dart';
import '../calendar/calendar_tab.dart';
import '../finance/finance_tab.dart';
import '../finance/widgets/transaction_editor_sheet.dart';
import '../home/home_tab.dart';
import '../settings/settings_tab.dart';
import 'widgets/floating_nav_bar.dart';
import 'widgets/native_ios_tab_bar.dart';

/// Primary navigation shell for **Diamond-Aevum**:
/// `[ Finance | Chart | HOME (center) | Calendar | Settings ]`
/// Implements `RouteAware` to hide the native iOS Liquid Glass `UITabBar`
/// whenever a modal bottom sheet, picker, dialog, or child route covers the shell.
class MainShell extends StatefulWidget {
  const MainShell({
    super.key,
    required this.settings,
    required this.finance,
    this.covered = false,
  });

  final AppSettingsController settings;
  final FinanceController finance;

  /// `true` while the lock screen, which is not a route, hides the shell.
  final bool covered;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell>
    with RouteAware, WidgetsBindingObserver {
  /// Index 2 = **Home** (centered).
  int _selectedIndex = 2;

  /// Shared payday-cycle offset synchronized between Finance and Chart (`0` = current cycle).
  int _cycleOffset = 0;

  /// `true` whenever a modal sheet, popup, dialog, or child route covers the shell.
  bool _routeCovered = false;
  ModalRoute<void>? _subscribedRoute;
  bool _addingFromWidget = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    appRouteObserver.closingRoutes.addListener(_onClosingRoutesChanged);
    HomeWidgetService.addRequested.addListener(_answerWidget);
    _syncAllOsPermissions();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _answerWidget();
        UpdateCheckService.checkOnStartup(context, widget.settings);
      }
    });
  }

  /// "Add" was pressed on the home screen widget: behind the lock screen it
  /// waits for the app to be unlocked.
  Future<void> _answerWidget() async {
    if (!mounted || widget.covered || _addingFromWidget) return;
    if (!HomeWidgetService.consumeAddRequest()) return;
    _addingFromWidget = true;
    setState(() {
      _selectedIndex = 0;
      _cycleOffset = 0;
    });
    await showTransactionEditorSheet(
      context: context,
      finance: widget.finance,
      settings: widget.settings,
      currencySymbol: widget.settings.currencySymbol,
    );
    _addingFromWidget = false;
  }

  @override
  void didUpdateWidget(MainShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.covered && !widget.covered) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _answerWidget());
    }
  }

  Future<void> _syncAllOsPermissions() async {
    final List<bool> states = await Future.wait<bool>(<Future<bool>>[
      NativeNotificationsService.getStatus(),
      NativePermissionsService.getCameraStatus(),
      NativePermissionsService.getGalleryStatus(),
    ]);
    if (!mounted) return;
    if (states[0] != widget.settings.notificationsEnabled) {
      await widget.settings.setNotificationsEnabled(states[0]);
    }
    if (states[1] != widget.settings.cameraPermissionGranted) {
      await widget.settings.saveCameraPermission(granted: states[1]);
    }
    if (states[2] != widget.settings.galleryPermissionGranted) {
      await widget.settings.saveGalleryPermission(granted: states[2]);
    }
    await DeviceCalendarStore.instance.refresh(
      syncEnabled: widget.settings.calendarSyncEnabled,
      selectedCalendarIds: widget.settings.selectedCalendarIds,
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _syncAllOsPermissions();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final ModalRoute<void>? route = ModalRoute.of(context);
    if (route != null && route != _subscribedRoute) {
      appRouteObserver.unsubscribe(this);
      appRouteObserver.subscribe(this, route);
      _subscribedRoute = route;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    HomeWidgetService.addRequested.removeListener(_answerWidget);
    appRouteObserver.closingRoutes.removeListener(_onClosingRoutesChanged);
    appRouteObserver.unsubscribe(this);
    super.dispose();
  }

  void _onClosingRoutesChanged() {
    if (mounted) setState(() {});
  }

  @override
  void didPushNext() {
    if (!_routeCovered) {
      setState(() => _routeCovered = true);
    }
  }

  @override
  void didPopNext() {
    if (_routeCovered) {
      setState(() => _routeCovered = false);
    }
  }

  void _selectTab(int index) {
    if (index == _selectedIndex) return;
    HapticFeedback.selectionClick();
    setState(() => _selectedIndex = index);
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
    final bool keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    final bool hideIosBar = widget.covered ||
        _routeCovered ||
        appRouteObserver.closingRoutes.value > 0 ||
        keyboardOpen;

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
              child: TabTransitionStack(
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
                  hidden: hideIosBar,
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
