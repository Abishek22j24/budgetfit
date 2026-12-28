import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../utils/currency_formatter.dart';
import '../utils/responsive_padding.dart';
import '../widgets/financial_summary_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/section_heading.dart';

class CalculationResultScreen extends StatelessWidget {
  const CalculationResultScreen({
    super.key,
    this.monthlyIncome = 0,
    this.groceryExpenses = 0,
    this.diningExpenses = 0,
    this.totalFoodExpenditure = 0,
    this.foodCostRatio = 0,
    this.remainingIncome = 0,
    this.onBackToCalculator,
  });

  final double monthlyIncome;
  final double groceryExpenses;
  final double diningExpenses;
  final double totalFoodExpenditure;
  final double foodCostRatio;
  final double remainingIncome;
  final VoidCallback? onBackToCalculator;

  static const double _maxContentWidth = 880;

  void _handleBack(BuildContext context) {
    if (onBackToCalculator != null) {
      onBackToCalculator!();
      return;
    }
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final remainingAccent =
        remainingIncome < 0 ? colorScheme.error : AppColors.positive;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculation Result'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: ResponsivePadding.screen(context),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxContentWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _RatioHeroCard(
                    foodCostRatio: foodCostRatio,
                    totalFoodExpenditure: totalFoodExpenditure,
                    monthlyIncome: monthlyIncome,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  const SectionHeading(
                    title: 'Key Totals',
                    subtitle: 'Summary of food spending and remaining budget',
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _ResponsiveCardGrid(
                    desktopColumns: 2,
                    children: [
                      FinancialSummaryCard(
                        title: 'Total Food Expenditure',
                        value:
                            CurrencyFormatter.formatInr(totalFoodExpenditure),
                        subtitle: 'Groceries and dining combined',
                        icon: Icons.shopping_bag_outlined,
                        accentColor: AppColors.caution,
                      ),
                      FinancialSummaryCard(
                        title: 'Remaining Income',
                        value: CurrencyFormatter.formatInr(remainingIncome),
                        subtitle: remainingIncome < 0
                            ? 'Food spending exceeds monthly income'
                            : 'Available after food expenses',
                        icon: Icons.savings_outlined,
                        accentColor: remainingAccent,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  const SectionHeading(
                    title: 'Expense Breakdown',
                    subtitle: 'Amounts entered for this monthly calculation',
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _ResponsiveCardGrid(
                    desktopColumns: 3,
                    children: [
                      FinancialSummaryCard(
                        title: 'Monthly Income',
                        value: CurrencyFormatter.formatInr(monthlyIncome),
                        subtitle: 'Household budget base',
                        icon: Icons.account_balance_outlined,
                        accentColor: colorScheme.primary,
                      ),
                      FinancialSummaryCard(
                        title: 'Grocery Expenses',
                        value: CurrencyFormatter.formatInr(groceryExpenses),
                        subtitle: _shareLabel(groceryExpenses),
                        icon: Icons.local_grocery_store_outlined,
                        accentColor: colorScheme.secondary,
                      ),
                      FinancialSummaryCard(
                        title: 'Dining Expenses',
                        value: CurrencyFormatter.formatInr(diningExpenses),
                        subtitle: _shareLabel(diningExpenses),
                        icon: Icons.restaurant_outlined,
                        accentColor: AppColors.deepBlueLight,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Card(
                    color: colorScheme.surfaceContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.info_outline,
                            size: AppSpacing.iconSm + 2,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              'Illustrative Note: This ratio is calculated '
                              'directly from your monthly household income, '
                              'grocery, and dining entries. Any interpretation '
                              'is for illustrative awareness only.',
                              style: theme.textTheme.bodySmall,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  PrimaryButton(
                    label: 'Back to Calculation',
                    icon: Icons.arrow_back,
                    isExpanded: true,
                    onPressed: () => _handleBack(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _shareLabel(double expense) {
    if (totalFoodExpenditure <= 0) {
      return '0.0% of food spend';
    }
    final share = (expense / totalFoodExpenditure) * 100;
    return '${CurrencyFormatter.formatPercent(share)} of food spend';
  }
}

class _RatioHeroCard extends StatelessWidget {
  const _RatioHeroCard({
    required this.foodCostRatio,
    required this.totalFoodExpenditure,
    required this.monthlyIncome,
  });

  final double foodCostRatio;
  final double totalFoodExpenditure;
  final double monthlyIncome;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final gradientColors = isDark
        ? const [Color(0xFF0A2E47), Color(0xFF0D5C56)]
        : const [AppColors.deepBlue, AppColors.teal];
    final clampedProgress = (foodCostRatio / 100).clamp(0.0, 1.0);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        boxShadow: [
          BoxShadow(
            color: gradientColors.first.withValues(
              alpha: isDark ? 0.35 : 0.22,
            ),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.xs),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: const Icon(
                  Icons.pie_chart_outline,
                  color: AppColors.white,
                  size: AppSpacing.iconMd - 2,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                'Food Cost Ratio',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: AppColors.white.withValues(alpha: 0.92),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            CurrencyFormatter.formatPercent(foodCostRatio),
            style: theme.textTheme.displaySmall?.copyWith(
              fontSize: 44,
              color: AppColors.white,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            '${CurrencyFormatter.formatInr(totalFoodExpenditure)} spent out of '
            '${CurrencyFormatter.formatInr(monthlyIncome)} monthly income',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.white.withValues(alpha: 0.88),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
            child: LinearProgressIndicator(
              value: clampedProgress,
              minHeight: 8,
              backgroundColor: AppColors.white.withValues(alpha: 0.22),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResponsiveCardGrid extends StatelessWidget {
  const _ResponsiveCardGrid({
    required this.desktopColumns,
    required this.children,
  });

  final int desktopColumns;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final int columns;
        if (width >= 760) {
          columns = desktopColumns;
        } else if (width >= 480) {
          columns = desktopColumns >= 2 ? 2 : 1;
        } else {
          columns = 1;
        }

        const spacing = AppSpacing.md;
        final itemWidth =
            ((width - (spacing * (columns - 1))) / columns).floorToDouble();

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: children
              .map(
                (child) => SizedBox(
                  width: itemWidth,
                  child: child,
                ),
              )
              .toList(),
        );
      },
    );
  }
}
