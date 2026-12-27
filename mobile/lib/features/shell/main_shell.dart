import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/diamond_aevum_app.dart';
import '../../core/icons/pixii_icons.dart';
import '../../core/services/native_calendar_service.dart';
import '../../core/services/native_notifications_service.dart';
import '../../core/services/native_permissions_service.dart';
import '../../core/services/receipt_scan_coordinator.dart';
import '../../core/services/update_check_service.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/state/finance_controller.dart';
import '../../core/widgets/ai_provider_icons.dart';
import '../../core/widgets/apple_surface.dart';
import '../../l10n/app_localizations.dart';
import '../budget/budget_tab.dart';
import '../calendar/calendar_tab.dart';
import '../finance/finance_tab.dart';
import '../finance/widgets/transaction_editor_sheet.dart';
import '../home/home_tab.dart';
import '../settings/settings_tab.dart';
import 'widgets/floating_nav_bar.dart';
import 'widgets/native_ios_tab_bar.dart';

/// Shell principale **Diamond-Aevum**:
/// `[ Finanza | Grafico | HOME (centro) | Calendario | Impostazioni ]`
/// Implementa `RouteAware` per nascondere istantaneamente la `UITabBar` nativa
/// Liquid Glass su iOS whenever un bottom sheet, picker, dialog o nuova pagina
/// viene aperto sopra la shell.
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

class _MainShellState extends State<MainShell>
    with RouteAware, WidgetsBindingObserver {
  /// Indice 2 = **Home** (al centro).
  int _selectedIndex = 2;

  /// Offset ciclo stipendio sincronizzato tra Finanza e Grafico (0 = ciclo corrente).
  int _cycleOffset = 0;

  /// `true` quando un modal sheet, popup, dialog o route figlia copre la shell.
  bool _routeCovered = false;
  ModalRoute<void>? _subscribedRoute;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _syncAllOsPermissions();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        UpdateCheckService.checkOnStartup(context, widget.settings);
      }
    });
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
    appRouteObserver.unsubscribe(this);
    super.dispose();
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
    final bool hideIosBar = _routeCovered || keyboardOpen;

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
              child: Stack(
                children: <Widget>[
                  IndexedStack(
                    index: _selectedIndex,
                    children: pages,
                  ),
                  AnimatedBuilder(
                    animation: ReceiptScanCoordinator.instance,
                    builder: (BuildContext ctx, Widget? _) {
                      final PendingReceiptReview? pending =
                          ReceiptScanCoordinator.instance.pendingReview;
                      final bool scanning =
                          ReceiptScanCoordinator.instance.isScanning;
                      if (!scanning && pending == null) {
                        return const SizedBox.shrink();
                      }
                      final ColorScheme scheme = Theme.of(ctx).colorScheme;
                      return Positioned(
                        top: 8,
                        left: 16,
                        right: 16,
                        child: Material(
                          color: Colors.transparent,
                          child: GestureDetector(
                            onTap: pending == null
                                ? null
                                : () {
                                    final PendingReceiptReview? review =
                                        ReceiptScanCoordinator.instance
                                            .consumePendingReview();
                                    if (review == null) return;
                                    showTransactionEditorSheet(
                                      context: context,
                                      finance: widget.finance,
                                      settings: widget.settings,
                                      currencySymbol:
                                          widget.settings.currencySymbol,
                                      initialKind: review.kind,
                                      initialCategoryId: review.categoryId,
                                      prefilledScanResult: review.result,
                                    );
                                  },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 11,
                              ),
                              decoration: BoxDecoration(
                                color: scheme.surfaceContainerHigh,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: scheme.outlineVariant,
                                  width: 0.8,
                                ),
                                boxShadow: <BoxShadow>[
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.14),
                                    blurRadius: 16,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: <Widget>[
                                  if (scanning)
                                    SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: scheme.primary,
                                      ),
                                    )
                                  else if (pending?.engine ==
                                      ReceiptScanEngine.ocr)
                                    Icon(
                                      PixiiIcons.ocrScan,
                                      size: 18,
                                      color: scheme.onSurface,
                                    )
                                  else
                                    const AiProviderIcon(
                                      provider: AiProviderKind.gemini,
                                      size: 18,
                                    ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      scanning
                                          ? l10n.receiptScanAnalyzing
                                          : l10n.receiptScanBannerReady,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: scheme.onSurface,
                                      ),
                                    ),
                                  ),
                                  if (pending != null) ...<Widget>[
                                    const SizedBox(width: 6),
                                    GestureDetector(
                                      onTap: ReceiptScanCoordinator
                                          .instance.clearPendingReview,
                                      child: Icon(
                                        PixiiIcons.close,
                                        size: 16,
                                        color: scheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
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
