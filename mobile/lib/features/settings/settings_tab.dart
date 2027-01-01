import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons/pixii_icons.dart';
import '../../core/services/native_notifications_service.dart';
import '../../core/services/native_permissions_service.dart';
import '../../core/services/native_security_service.dart';
import '../../core/state/app_settings_controller.dart';
import '../../core/state/finance_controller.dart';
import '../../core/widgets/apple_surface.dart';
import '../../core/widgets/edge_back_gesture.dart';
import '../../core/widgets/empty_figures.dart';
import '../../core/widgets/line_figure.dart';
import '../../l10n/app_localizations.dart';
import 'sections/advanced_section.dart';
import 'sections/appearance_section.dart';
import 'sections/danger_section.dart';
import 'sections/data_sync_section.dart';
import 'sections/debug_section.dart';
import 'sections/feedback_section.dart';
import 'sections/finance_section.dart';
import 'sections/info_section.dart';
import 'sections/language_section.dart';
import 'sections/permissions_section.dart';
import 'sections/privacy_section.dart';
import 'sections/profile_section.dart';
import 'sections/security_section.dart';
import 'sections/updates_section.dart';
import 'sections/settings_page.dart';

/// Grouped **Settings** tab with live highlighter search:
/// Profile (avatar presets & gallery/camera crop), Finance, Data Sync,
/// Advanced (CSV/Excel export & import, AI & offline OCR receipt scanning),
/// Language, Appearance (collapsible 9+9 themes), Permissions, Security,
/// Updates (standalone Android), hidden Debug Mode tools, Info, and Danger zone.
class SettingsTab extends StatefulWidget {
  const SettingsTab({
    super.key,
    required this.settings,
    required this.finance,
  });

  final AppSettingsController settings;
  final FinanceController finance;

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab>
    with WidgetsBindingObserver {
  DeviceSecurityCapabilities _securityCaps =
      DeviceSecurityCapabilities.unsupported;
  late final TextEditingController _searchCtrl;
  late final FocusNode _searchFocusNode;
  String _searchQuery = '';

  AppSettingsController get settings => widget.settings;
  FinanceController get finance => widget.finance;

  @override
  void initState() {
    super.initState();
    _searchCtrl = TextEditingController();
    _searchFocusNode = FocusNode()..addListener(_onSearchFocusChanged);
    WidgetsBinding.instance.addObserver(this);
    _refreshNativeStates();
  }

  void _onSearchFocusChanged() {
    if (mounted) setState(() {});
  }

  bool get _searchOpen => _searchFocusNode.hasFocus || _searchQuery.isNotEmpty;

  void _closeSearch() {
    HapticFeedback.selectionClick();
    _searchFocusNode.unfocus();
    _searchCtrl.clear();
    setState(() => _searchQuery = '');
  }

  @override
  void dispose() {
    _searchFocusNode
      ..removeListener(_onSearchFocusChanged)
      ..dispose();
    _searchCtrl.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshNativeStates();
    }
  }

  void _refreshNativeStates() {
    NativeSecurityService.getCapabilities().then((
      DeviceSecurityCapabilities caps,
    ) {
      if (mounted) setState(() => _securityCaps = caps);
    });
    NativeNotificationsService.getStatus().then((bool granted) {
      if (granted != settings.notificationsEnabled) {
        settings.setNotificationsEnabled(granted);
      }
    });
    NativePermissionsService.getCameraStatus().then((bool granted) {
      if (granted != settings.cameraPermissionGranted) {
        settings.saveCameraPermission(granted: granted);
      }
    });
    NativePermissionsService.getGalleryStatus().then((bool granted) {
      if (granted != settings.galleryPermissionGranted) {
        settings.saveGalleryPermission(granted: granted);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final bool searching = _searchQuery.trim().isNotEmpty;

    final SettingsPage page = SettingsPage(
      context: context,
      settings: settings,
      finance: finance,
      query: _searchQuery,
    );
    final List<Widget> sections = <Widget>[
      // From what is used most to what is opened once in a while. Deleting
      // everything always stays at the bottom.
      ...profileSection(page),
      ...financeSection(page),
      ...securitySection(
        page,
        capabilities: _securityCaps,
        onCapabilities: (DeviceSecurityCapabilities caps) =>
            setState(() => _securityCaps = caps),
      ),
      ...permissionsSection(page),
      ...advancedSection(page),
      ...dataSyncSection(page),
      ...appearanceSection(page),
      ...languageSection(page),
      ...privacySection(page),
      ...feedbackSection(page),
      ...updatesSection(page),
      ...infoSection(page),
      ...debugSection(page),
      ...dangerSection(page),
    ];

    final Widget list = SearchHighlightScope(
      query: _searchQuery,
      child: ListView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 124),
        children: <Widget>[
          EditorialEyebrow(l10n.appName),
          const SizedBox(height: 4),
          Text(
            l10n.settingsTitle,
            style: textTheme.headlineMedium?.copyWith(
              fontSize: 30,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.9,
            ),
          ),
          const SizedBox(height: 14),

          // Floating capsule search bar matching Diamond-Aevum's editorial surface styling
          Row(
            children: <Widget>[
              Expanded(
                child: GestureDetector(
                  onTap: () => _searchFocusNode.requestFocus(),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOutCubic,
                    height: 46,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: _searchFocusNode.hasFocus || searching
                            ? scheme.onSurface.withValues(alpha: 0.28)
                            : scheme.outlineVariant,
                        width: _searchFocusNode.hasFocus || searching ? 1.1 : 0.8,
                      ),
                      boxShadow: scheme.brightness == Brightness.dark
                          ? null
                          : <BoxShadow>[
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.04),
                                blurRadius: 18,
                                offset: const Offset(0, 5),
                              ),
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.02),
                                blurRadius: 4,
                                offset: const Offset(0, 1),
                              ),
                            ],
                    ),
                    child: Row(
                      children: <Widget>[
                        Icon(
                          PixiiIcons.search,
                          size: 17,
                          color: _searchFocusNode.hasFocus || searching
                              ? scheme.onSurface
                              : scheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Theme(
                            data: Theme.of(context).copyWith(
                              inputDecorationTheme: const InputDecorationTheme(
                                filled: false,
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                disabledBorder: InputBorder.none,
                                errorBorder: InputBorder.none,
                                focusedErrorBorder: InputBorder.none,
                              ),
                            ),
                            child: TextField(
                              controller: _searchCtrl,
                              focusNode: _searchFocusNode,
                              textInputAction: TextInputAction.search,
                              cursorColor: scheme.primary,
                              onChanged: (String value) {
                                setState(() => _searchQuery = value);
                              },
                              style: textTheme.bodyMedium?.copyWith(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w500,
                                letterSpacing: -0.15,
                                color: scheme.onSurface,
                              ),
                              decoration: InputDecoration(
                                isCollapsed: true,
                                filled: false,
                                fillColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                disabledBorder: InputBorder.none,
                                errorBorder: InputBorder.none,
                                focusedErrorBorder: InputBorder.none,
                                contentPadding: EdgeInsets.zero,
                                hintText: l10n.settingsSearchHint,
                                hintStyle: TextStyle(
                                  color:
                                      scheme.onSurfaceVariant.withValues(alpha: 0.8),
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: -0.15,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                alignment: Alignment.centerLeft,
                child: !_searchOpen
                    ? const SizedBox(height: 46)
                    : Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: IconButton(
                          key: const ValueKey<String>('search-close'),
                          onPressed: _closeSearch,
                          tooltip: l10n.commonCancel,
                          icon: Icon(PixiiIcons.close, size: 17),
                          style: IconButton.styleFrom(
                            backgroundColor: scheme.surfaceContainerHigh,
                            foregroundColor: scheme.onSurface,
                            minimumSize: const Size.square(44),
                            fixedSize: const Size.square(44),
                            // The row keeps the height of the field.
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                        ),
                      ),
              ),
            ],
          ),

          if (sections.isEmpty && searching) ...<Widget>[
            const SizedBox(height: 22),
            AppleGroupedCard(
              tintSoft: true,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
              child: Column(
                children: <Widget>[
                  LineFigureView(
                    figure: const EmptyDrawersFigure(),
                    ground: scheme.surfaceContainerHigh,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    l10n.settingsSearchEmpty(_searchQuery.trim()),
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ] else
            ...sections,
        ],
      ),
    );

    // Going back leaves the search before anything else, only while this tab is
    // the one on screen.
    return PopScope<Object?>(
      canPop: !_searchOpen || !Visibility.of(context),
      onPopInvokedWithResult: (bool didPop, _) {
        if (!didPop) _closeSearch();
      },
      child: EdgeBackGesture(
        enabled: _searchOpen,
        onBack: _closeSearch,
        child: list,
      ),
    );
  }
}
