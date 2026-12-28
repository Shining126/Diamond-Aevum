import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Descriptor for an item inside the native iOS UIKit `UITabBar`.
class NativeIosTabItem {
  const NativeIosTabItem({
    required this.label,
    required this.sfSymbol,
    required this.selectedSfSymbol,
  });

  final String label;
  final String sfSymbol;
  final String selectedSfSymbol;
}

/// Hosts the native iOS `UITabBar` via `UiKitView`.
/// When built against the iOS 26 SDK, automatically inherits system **Liquid Glass**,
/// dynamic refraction, and native lens animations.
/// When [hidden] is `true` (e.g. during modal sheets, pickers, dialogs, or keyboard input),
/// hides the underlying `UITabBar` natively so it never bleeds over foreground overlays.
class NativeIosTabBar extends StatefulWidget {
  const NativeIosTabBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelect,
    this.hidden = false,
  });

  final List<NativeIosTabItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final bool hidden;

  @override
  State<NativeIosTabBar> createState() => _NativeIosTabBarState();
}

class _NativeIosTabBarState extends State<NativeIosTabBar> {
  MethodChannel? _channel;
  bool? _lastIsDark;

  Map<String, Object> _buildPayload(bool isDark) {
    return <String, Object>{
      'labels': widget.items.map((NativeIosTabItem i) => i.label).toList(),
      'symbols': widget.items.map((NativeIosTabItem i) => i.sfSymbol).toList(),
      'selectedSymbols':
          widget.items.map((NativeIosTabItem i) => i.selectedSfSymbol).toList(),
      'selectedIndex': widget.selectedIndex,
      'isDark': isDark,
      'hidden': widget.hidden,
    };
  }

  void _syncToNative(bool isDark) {
    _channel?.invokeMethod<void>('update', _buildPayload(isDark));
  }

  @override
  void didUpdateWidget(covariant NativeIosTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final bool labelsChanged = oldWidget.items.length != widget.items.length ||
        List<int>.generate(widget.items.length, (int i) => i).any(
          (int i) => oldWidget.items[i].label != widget.items[i].label,
        );
    if (oldWidget.selectedIndex != widget.selectedIndex ||
        oldWidget.hidden != widget.hidden ||
        _lastIsDark != isDark ||
        labelsChanged) {
      _lastIsDark = isDark;
      _syncToNative(isDark);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    if (_lastIsDark != null && _lastIsDark != isDark) {
      _lastIsDark = isDark;
      _syncToNative(isDark);
    } else {
      _lastIsDark = isDark;
    }
  }

  @override
  void dispose() {
    _channel?.setMethodCallHandler(null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final double bottomInset = MediaQuery.paddingOf(context).bottom;

    return IgnorePointer(
      ignoring: widget.hidden,
      child: SizedBox(
        height: 76 + bottomInset,
        width: double.infinity,
        child: UiKitView(
          viewType: 'diamond_aevum/ios_tab_bar',
          creationParams: _buildPayload(isDark),
          creationParamsCodec: const StandardMessageCodec(),
          onPlatformViewCreated: (int viewId) {
            final MethodChannel channel =
                MethodChannel('diamond_aevum/ios_tab_bar_$viewId');
            channel.setMethodCallHandler((MethodCall call) async {
              if (call.method == 'onSelect' && call.arguments is int) {
                widget.onSelect(call.arguments as int);
              }
            });
            _channel = channel;
            // Sync immediately in case `hidden` or theme brightness changed during mount.
            _syncToNative(isDark);
          },
        ),
      ),
    );
  }
}
