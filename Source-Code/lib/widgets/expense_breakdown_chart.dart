import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../utils/currency_formatter.dart';

class ExpenseBreakdownChart extends StatelessWidget {
  const ExpenseBreakdownChart({
    super.key,
    required this.groceryExpenses,
    required this.diningExpenses,
    required this.totalFoodExpenditure,
    required this.grocerySharePercent,
    required this.diningSharePercent,
  });

  final double groceryExpenses;
  final double diningExpenses;
  final double totalFoodExpenditure;
  final double grocerySharePercent;
  final double diningSharePercent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = colorScheme.brightness == Brightness.dark;

    final groceryColor = isDark ? AppColors.tealLight : AppColors.teal;
    final diningColor =
        isDark ? const Color(0xFF7CC0EB) : AppColors.deepBlue;
    final hasExpenses = totalFoodExpenditure > 0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isCompact = constraints.maxWidth < 460;

            final chart = SizedBox(
              width: 176,
              height: 176,
              child: CustomPaint(
                painter: _DonutChartPainter(
                  groceryExpenses: groceryExpenses,
                  diningExpenses: diningExpenses,
                  groceryColor: groceryColor,
                  diningColor: diningColor,
                  emptyTrackColor: colorScheme.outlineVariant,
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          hasExpenses ? 'Total Food' : 'No Expenses',
                          style: theme.textTheme.labelSmall,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 2),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            CurrencyFormatter.formatInr(
                              totalFoodExpenditure,
                              decimals: 0,
                            ),
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );

            final legend = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                _LegendItem(
                  color: groceryColor,
                  icon: Icons.local_grocery_store_outlined,
                  label: 'Grocery Expenses',
                  amount: CurrencyFormatter.formatInr(groceryExpenses),
                  percentage:
                      CurrencyFormatter.formatPercent(grocerySharePercent),
                ),
                const SizedBox(height: AppSpacing.md),
                const Divider(),
                const SizedBox(height: AppSpacing.md),
                _LegendItem(
                  color: diningColor,
                  icon: Icons.restaurant_outlined,
                  label: 'Dining Expenses',
                  amount: CurrencyFormatter.formatInr(diningExpenses),
                  percentage:
                      CurrencyFormatter.formatPercent(diningSharePercent),
                ),
                if (!hasExpenses) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Both grocery and dining amounts are ₹0.00, so no expense '
                    'distribution is shown yet.',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ],
            );

            if (isCompact) {
              return Column(
                children: [
                  Center(child: chart),
                  const SizedBox(height: AppSpacing.lg),
                  legend,
                ],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                chart,
                const SizedBox(width: AppSpacing.xl),
                Expanded(child: legend),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({
    required this.color,
    required this.icon,
    required this.label,
    required this.amount,
    required this.percentage,
  });

  final Color color;
  final IconData icon;
  final String label;
  final String amount;
  final String percentage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Icon(
                    icon,
                    size: 16,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: AppSpacing.xxs),
                  Expanded(
                    child: Text(
                      label,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                amount,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xs + 2,
            vertical: AppSpacing.xxs,
          ),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          ),
          child: Text(
            percentage,
            style: theme.textTheme.labelMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

class _DonutChartPainter extends CustomPainter {
  const _DonutChartPainter({
    required this.groceryExpenses,
    required this.diningExpenses,
    required this.groceryColor,
    required this.diningColor,
    required this.emptyTrackColor,
  });

  final double groceryExpenses;
  final double diningExpenses;
  final Color groceryColor;
  final Color diningColor;
  final Color emptyTrackColor;

  static const double _strokeWidth = 22;
  static const double _fullCircle = math.pi * 2;
  static const double _startAngle = -math.pi / 2;
  static const double _gapRadians = 0.04;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - _strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final basePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _strokeWidth
      ..strokeCap = StrokeCap.butt;

    final safeGrocery = groceryExpenses > 0 ? groceryExpenses : 0.0;
    final safeDining = diningExpenses > 0 ? diningExpenses : 0.0;
    final total = safeGrocery + safeDining;

    if (total <= 0) {
      basePaint.color = emptyTrackColor;
      canvas.drawArc(rect, 0, _fullCircle, false, basePaint);
      return;
    }

    if (safeGrocery > 0 && safeDining == 0) {
      basePaint.color = groceryColor;
      canvas.drawArc(rect, _startAngle, _fullCircle, false, basePaint);
      return;
    }

    if (safeDining > 0 && safeGrocery == 0) {
      basePaint.color = diningColor;
      canvas.drawArc(rect, _startAngle, _fullCircle, false, basePaint);
      return;
    }

    final rawGrocerySweep = (safeGrocery / total) * _fullCircle;
    final rawDiningSweep = (safeDining / total) * _fullCircle;
    final useGap = rawGrocerySweep > _gapRadians * 1.5 &&
        rawDiningSweep > _gapRadians * 1.5;
    final gap = useGap ? _gapRadians : 0.0;

    basePaint.color = groceryColor;
    canvas.drawArc(
      rect,
      _startAngle,
      rawGrocerySweep - gap,
      false,
      basePaint,
    );

    basePaint.color = diningColor;
    canvas.drawArc(
      rect,
      _startAngle + rawGrocerySweep,
      rawDiningSweep - gap,
      false,
      basePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _DonutChartPainter oldDelegate) {
    return oldDelegate.groceryExpenses != groceryExpenses ||
        oldDelegate.diningExpenses != diningExpenses ||
        oldDelegate.groceryColor != groceryColor ||
        oldDelegate.diningColor != diningColor ||
        oldDelegate.emptyTrackColor != emptyTrackColor;
  }
}
