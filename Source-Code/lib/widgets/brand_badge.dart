import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';

class BrandBadge extends StatelessWidget {
  const BrandBadge({
    super.key,
    required this.icon,
    this.size = AppSpacing.iconLg,
  });

  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
      child: Icon(
        icon,
        size: size,
        color: colorScheme.onSecondaryContainer,
      ),
    );
  }
}
