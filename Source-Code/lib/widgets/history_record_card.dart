import 'package:material_ui/material_ui.dart';

import '../models/food_cost_interpretation.dart';
import '../models/food_cost_record.dart';
import '../services/food_cost_interpreter_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../utils/currency_formatter.dart';
import '../utils/date_formatter.dart';

class HistoryRecordCard extends StatelessWidget {
  const HistoryRecordCard({
    super.key,
    required this.record,
    required this.onTap,
    this.onDelete,
  });

  final FoodCostRecord record;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  static const FoodCostInterpreterService _interpreter =
      FoodCostInterpreterService();

  static Color _tierColor(FoodSpendingTier tier, ColorScheme scheme) {
    final isDark = scheme.brightness == Brightness.dark;
    switch (tier) {
      case FoodSpendingTier.lower:
        return isDark ? AppColors.tealLight : AppColors.positive;
      case FoodSpendingTier.moderate:
        return isDark ? const Color(0xFF7CC0EB) : AppColors.deepBlueLight;
      case FoodSpendingTier.higher:
        return isDark ? const Color(0xFFFBBF24) : AppColors.caution;
      case FoodSpendingTier.veryHigh:
        return isDark ? AppColors.dangerDark : AppColors.danger;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final interpretation = _interpreter.interpret(record.foodCostRatio);
    final badgeColor = _tierColor(interpretation.tier, colorScheme);
    final borderRadius = BorderRadius.circular(AppSpacing.radiusLg);

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: borderRadius,
        border: Border.all(color: colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: borderRadius,
        child: InkWell(
          borderRadius: borderRadius,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 16,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Expanded(
                      child: Text(
                        DateFormatter.formatShortDateTime(record.calculatedAt),
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xxs,
                      ),
                      decoration: BoxDecoration(
                        color: badgeColor.withValues(alpha: 0.12),
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusXl),
                        border: Border.all(
                          color: badgeColor.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Text(
                        CurrencyFormatter.formatPercent(record.foodCostRatio),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: badgeColor,
                          fontWeight: FontWeight.w700,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                const Divider(),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: _MetricColumn(
                        label: 'Monthly Income',
                        value:
                            CurrencyFormatter.formatInr(record.monthlyIncome),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: _MetricColumn(
                        label: 'Total Food Spend',
                        value: CurrencyFormatter.formatInr(
                          record.totalFoodExpenditure,
                        ),
                      ),
                    ),
                    if (onDelete != null)
                      IconButton(
                        tooltip: 'Delete record',
                        icon: Icon(
                          Icons.delete_outline,
                          color: colorScheme.error,
                          size: AppSpacing.iconMd - 2,
                        ),
                        onPressed: onDelete,
                      )
                    else
                      Icon(
                        Icons.chevron_right,
                        color: colorScheme.onSurfaceVariant,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MetricColumn extends StatelessWidget {
  const _MetricColumn({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: theme.textTheme.labelSmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
