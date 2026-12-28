import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../utils/currency_formatter.dart';
import 'financial_summary_card.dart';

class DashboardSummaryGrid extends StatelessWidget {
  const DashboardSummaryGrid({
    super.key,
    this.monthlyIncome = 0,
    this.totalFoodExpenditure = 0,
    this.foodCostRatio = 0,
    this.remainingIncome = 0,
  });

  final double monthlyIncome;
  final double totalFoodExpenditure;
  final double foodCostRatio;
  final double remainingIncome;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final remainingAccent =
        remainingIncome < 0 ? colorScheme.error : AppColors.positive;

    final cards = [
      FinancialSummaryCard(
        title: 'Monthly Household Income',
        value: CurrencyFormatter.formatInr(monthlyIncome),
        subtitle: 'Total monthly budget base',
        icon: Icons.account_balance_outlined,
        accentColor: colorScheme.primary,
      ),
      FinancialSummaryCard(
        title: 'Total Food Expenditure',
        value: CurrencyFormatter.formatInr(totalFoodExpenditure),
        subtitle: 'Groceries + dining combined',
        icon: Icons.restaurant_outlined,
        accentColor: AppColors.caution,
      ),
      FinancialSummaryCard(
        title: 'Food Cost Ratio',
        value: CurrencyFormatter.formatPercent(foodCostRatio),
        subtitle: 'Share of monthly income',
        icon: Icons.pie_chart_outline,
        accentColor: colorScheme.secondary,
      ),
      FinancialSummaryCard(
        title: 'Remaining Income',
        value: CurrencyFormatter.formatInr(remainingIncome),
        subtitle: remainingIncome < 0
            ? 'Food spend exceeds income'
            : 'Income after food expenses',
        icon: Icons.savings_outlined,
        accentColor: remainingAccent,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final int columns;
        if (width >= 900) {
          columns = 4;
        } else if (width >= 440) {
          columns = 2;
        } else {
          columns = 1;
        }

        const spacing = AppSpacing.md;
        final itemWidth =
            ((width - (spacing * (columns - 1))) / columns).floorToDouble();

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: cards
              .map(
                (card) => SizedBox(
                  width: itemWidth,
                  child: card,
                ),
              )
              .toList(),
        );
      },
    );
  }
}
