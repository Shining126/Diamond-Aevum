import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../icons/pixii_icons.dart';

OverlayEntry? _activeToastEntry;
Timer? _activeToastTimer;

/// Displays a lightweight top-aligned floating toast banner below the status bar /
/// Dynamic Island, avoiding overlap with the bottom navigation bars on iOS and Android.
void showAppToast(
  BuildContext context,
  String message, {
  IconData? icon,
  Duration duration = const Duration(milliseconds: 2400),
}) {
  final OverlayState? overlay = Overlay.maybeOf(context, rootOverlay: true);
  if (overlay != null) {
    showOverlayToast(overlay, message, icon: icon, duration: duration);
  }
}

/// Same as [showAppToast], for code that lives above the navigator.
void showOverlayToast(
  OverlayState overlay,
  String message, {
  IconData? icon,
  Duration duration = const Duration(milliseconds: 2400),
}) {

  _activeToastTimer?.cancel();
  _activeToastEntry?.remove();
  _activeToastEntry = null;

  final OverlayEntry entry = OverlayEntry(
    builder: (BuildContext overlayCtx) {
      return _TopFloatingToast(
        message: message,
        icon: icon ?? PixiiIcons.info,
      );
    },
  );

  _activeToastEntry = entry;
  overlay.insert(entry);
  _activeToastTimer = Timer(duration, () {
    entry.remove();
    if (_activeToastEntry == entry) {
      _activeToastEntry = null;
    }
  });
}

class _TopFloatingToast extends StatefulWidget {
  const _TopFloatingToast({
    required this.message,
    required this.icon,
  });

  final String message;
  final IconData icon;

  @override
  State<_TopFloatingToast> createState() => _TopFloatingToastState();
}

class _TopFloatingToastState extends State<_TopFloatingToast>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _opacity = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
    _slide = Tween<Offset>(
      begin: const Offset(0, -0.35),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool isDark = scheme.brightness == Brightness.dark;
    final double topInset = MediaQuery.paddingOf(context).top;

    return Positioned(
      top: topInset + 10,
      left: 20,
      right: 20,
      child: IgnorePointer(
        child: FadeTransition(
          opacity: _opacity,
          child: SlideTransition(
            position: _slide,
            child: Center(
              child: Semantics(
                liveRegion: true,
                child: Material(
                color: Colors.transparent,
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 420),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: isDark
                        ? scheme.surfaceContainerHigh
                        : scheme.onSurface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.12)
                          : Colors.black.withValues(alpha: 0.08),
                      width: 0.8,
                    ),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: Colors.black
                            .withValues(alpha: isDark ? 0.42 : 0.16),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        widget.icon,
                        size: 17,
                        color: isDark ? scheme.onSurface : scheme.surface,
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          widget.message,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            height: 1.3,
                            color: isDark ? scheme.onSurface : scheme.surface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
