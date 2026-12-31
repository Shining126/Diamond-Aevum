import 'package:material_ui/material_ui.dart';

import '../icons/pixii_icons.dart';

/// The icon of a category on its soft square.
class CategoryTile extends StatelessWidget {
  const CategoryTile({super.key, required this.iconKey, this.small = false});

  /// Null for a category that no longer exists.
  final String? iconKey;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final double size = small ? 34 : 36;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(small ? 10 : 11),
      ),
      child: Icon(
        PixiiIcons.resolveCategory(iconKey ?? 'other'),
        size: small ? 17 : 18,
        color: scheme.onSurface,
      ),
    );
  }
}
