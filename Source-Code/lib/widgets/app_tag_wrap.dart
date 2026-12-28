import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';

class AppTagItem {
  const AppTagItem({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;
}

class AppTagWrap extends StatelessWidget {
  const AppTagWrap({
    super.key,
    required this.items,
  });

  final List<AppTagItem> items;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: items
          .map(
            (item) => Chip(
              avatar: Icon(item.icon, size: AppSpacing.iconSm),
              label: Text(item.label),
            ),
          )
          .toList(),
    );
  }
}
