import 'package:flutter/material.dart';

import '../models/food_cost_interpretation.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

class RatioInterpretationCard extends StatelessWidget {
  const RatioInterpretationCard({
    super.key,
    required this.interpretation,
  });

  final FoodCostInterpretation interpretation;

  static _TierVisual _visualFor(FoodSpendingTier tier, ColorScheme scheme) {
    final isDark = scheme.brightness == Brightness.dark;
    switch (tier) {
      case FoodSpendingTier.lower:
        return _TierVisual(
          color: isDark ? AppColors.tealLight : AppColors.positive,
          icon: Icons.check_circle_outline,
        );
      case FoodSpendingTier.moderate:
        return _TierVisual(
          color: isDark ? const Color(0xFF7CC0EB) : AppColors.deepBlueLight,
          icon: Icons.analytics_outlined,
        );
      case FoodSpendingTier.higher:
        return _TierVisual(
          color: isDark ? const Color(0xFFFBBF24) : AppColors.caution,
          icon: Icons.warning_amber_rounded,
        );
      case FoodSpendingTier.veryHigh:
        return _TierVisual(
          color: isDark ? AppColors.dangerDark : AppColors.danger,
          icon: Icons.error_outline,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final visual = _visualFor(interpretation.tier, colorScheme);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md + 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSpacing.xs),
                  decoration: BoxDecoration(
                    color: visual.color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                  ),
                  child: Icon(
                    visual.icon,
                    color: visual.color,
                    size: AppSpacing.iconMd - 2,
                  ),
                ),
                Text(
                  interpretation.label,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xs + 2,
                    vertical: AppSpacing.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: visual.color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    border: Border.all(
                      color: visual.color.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Text(
                    interpretation.rangeLabel,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: visual.color,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              interpretation.explanation,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            _TierScaleBar(
              activeTier: interpretation.tier,
              colorScheme: colorScheme,
            ),
            const SizedBox(height: AppSpacing.md),
            const Divider(),
            const SizedBox(height: AppSpacing.sm),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline,
                  size: AppSpacing.iconSm,
                  color: colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    FoodCostInterpretation.disclaimer,
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TierScaleBar extends StatelessWidget {
  const _TierScaleBar({
    required this.activeTier,
    required this.colorScheme,
  });

  final FoodSpendingTier activeTier;
  final ColorScheme colorScheme;

  static const List<(FoodSpendingTier, String)> _bands = [
    (FoodSpendingTier.lower, '<20%'),
    (FoodSpendingTier.moderate, '20–<35%'),
    (FoodSpendingTier.higher, '35–<50%'),
    (FoodSpendingTier.veryHigh, '50%+'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: _bands.map((band) {
        final tier = band.$1;
        final shortLabel = band.$2;
        final isActive = tier == activeTier;
        final visual = RatioInterpretationCard._visualFor(tier, colorScheme);

        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: tier == FoodSpendingTier.veryHigh ? 0 : AppSpacing.xxs,
            ),
            child: Column(
              children: [
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: isActive
                        ? visual.color
                        : visual.color.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                  ),
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  shortLabel,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: isActive
                        ? visual.color
                        : colorScheme.onSurfaceVariant,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _TierVisual {
  const _TierVisual({
    required this.color,
    required this.icon,
  });

  final Color color;
  final IconData icon;
}
