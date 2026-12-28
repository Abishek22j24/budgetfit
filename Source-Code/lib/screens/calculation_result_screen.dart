import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/food_cost_record.dart';
import '../models/food_cost_result.dart';
import '../services/calculation_storage_service.dart';
import '../services/database_service.dart';
import '../services/food_cost_interpreter_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../utils/currency_formatter.dart';
import '../utils/responsive_padding.dart';
import '../widgets/expense_breakdown_chart.dart';
import '../widgets/financial_summary_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/ratio_interpretation_card.dart';
import '../widgets/secondary_button.dart';
import '../widgets/section_heading.dart';

class CalculationResultScreen extends StatefulWidget {
  const CalculationResultScreen({
    super.key,
    required this.result,
    this.onBackToCalculator,
    this.onSaved,
    this.isAlreadySaved = false,
  });

  final FoodCostResult result;
  final VoidCallback? onBackToCalculator;
  final VoidCallback? onSaved;
  final bool isAlreadySaved;

  @override
  State<CalculationResultScreen> createState() =>
      _CalculationResultScreenState();
}

class _CalculationResultScreenState extends State<CalculationResultScreen> {
  static const FoodCostInterpreterService _interpreter =
      FoodCostInterpreterService();

  bool _isSaving = false;
  late bool _isSaved;

  @override
  void initState() {
    super.initState();
    _isSaved = widget.isAlreadySaved;
  }

  void _handleBack() {
    if (widget.onBackToCalculator != null) {
      widget.onBackToCalculator!();
      return;
    }
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _handleSave() async {
    if (_isSaving || _isSaved) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final messenger = ScaffoldMessenger.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    try {
      final record = FoodCostRecord.fromResult(
        widget.result,
        calculatedAt: DateTime.now(),
      );
      await DatabaseService.instance.insertRecord(record);

      if (!mounted) {
        return;
      }

      setState(() {
        _isSaving = false;
        _isSaved = true;
      });
      widget.onSaved?.call();

      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Calculation saved to local history.'),
          ),
        );
    } on DatabaseStorageException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isSaving = false;
      });
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            backgroundColor: colorScheme.error,
            content: Text(
              error.message,
              style: TextStyle(color: colorScheme.onError),
            ),
          ),
        );
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isSaving = false;
      });
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            backgroundColor: colorScheme.error,
            content: Text(
              'Unable to save this calculation right now. Please try again.',
              style: TextStyle(color: colorScheme.onError),
            ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final result = widget.result;
    final remainingAccent =
        result.isOverIncome ? colorScheme.error : AppColors.positive;
    final interpretation = _interpreter.interpret(result.foodCostRatio);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculation Result'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: ResponsivePadding.screen(context),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
            maxWidth: AppConstants.maxWideContentWidth,
          ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _RatioHeroCard(
                    foodCostRatio: result.foodCostRatio,
                    totalFoodExpenditure: result.totalFoodExpenditure,
                    monthlyIncome: result.monthlyIncome,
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
                        value: CurrencyFormatter.formatInr(
                          result.totalFoodExpenditure,
                        ),
                        subtitle: 'Groceries and dining combined',
                        icon: Icons.shopping_bag_outlined,
                        accentColor: AppColors.caution,
                      ),
                      FinancialSummaryCard(
                        title: 'Remaining Income',
                        value: CurrencyFormatter.formatInr(
                          result.remainingIncome,
                        ),
                        subtitle: result.isOverIncome
                            ? 'Food spending exceeds monthly income'
                            : 'Available after food expenses',
                        icon: Icons.savings_outlined,
                        accentColor: remainingAccent,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  const SectionHeading(
                    title: 'Food Expense Breakdown',
                    subtitle: 'Share of groceries versus dining expenses',
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ExpenseBreakdownChart(
                    groceryExpenses: result.groceryExpenses,
                    diningExpenses: result.diningExpenses,
                    totalFoodExpenditure: result.totalFoodExpenditure,
                    grocerySharePercent: result.grocerySharePercent,
                    diningSharePercent: result.diningSharePercent,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  const SectionHeading(
                    title: 'Detailed Amounts',
                    subtitle: 'Amounts entered for this monthly calculation',
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _ResponsiveCardGrid(
                    desktopColumns: 3,
                    children: [
                      FinancialSummaryCard(
                        title: 'Monthly Income',
                        value: CurrencyFormatter.formatInr(
                          result.monthlyIncome,
                        ),
                        subtitle: 'Household budget base',
                        icon: Icons.account_balance_outlined,
                        accentColor: colorScheme.primary,
                      ),
                      FinancialSummaryCard(
                        title: 'Grocery Expenses',
                        value: CurrencyFormatter.formatInr(
                          result.groceryExpenses,
                        ),
                        subtitle:
                            '${CurrencyFormatter.formatPercent(result.grocerySharePercent)} of food spend',
                        icon: Icons.local_grocery_store_outlined,
                        accentColor: colorScheme.secondary,
                      ),
                      FinancialSummaryCard(
                        title: 'Dining Expenses',
                        value: CurrencyFormatter.formatInr(
                          result.diningExpenses,
                        ),
                        subtitle:
                            '${CurrencyFormatter.formatPercent(result.diningSharePercent)} of food spend',
                        icon: Icons.restaurant_outlined,
                        accentColor: AppColors.deepBlueLight,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  const SectionHeading(
                    title: 'Illustrative Indicator',
                    subtitle: 'Spending band based on your entered ratio',
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  RatioInterpretationCard(interpretation: interpretation),
                  const SizedBox(height: AppSpacing.lg),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isCompact = constraints.maxWidth < 440;
                      final saveLabel =
                          _isSaved ? 'Saved' : 'Save Calculation';
                      final saveIcon = _isSaved
                          ? Icons.check_circle_outline
                          : Icons.save_outlined;

                      if (isCompact) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            PrimaryButton(
                              label: saveLabel,
                              icon: saveIcon,
                              isLoading: _isSaving,
                              isExpanded: true,
                              onPressed: _isSaved ? null : _handleSave,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            SecondaryButton(
                              label: 'Back to Calculation',
                              icon: Icons.arrow_back,
                              isExpanded: true,
                              onPressed: _handleBack,
                            ),
                          ],
                        );
                      }

                      return Row(
                        children: [
                          Expanded(
                            child: SecondaryButton(
                              label: 'Back to Calculation',
                              icon: Icons.arrow_back,
                              onPressed: _handleBack,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            flex: 2,
                            child: PrimaryButton(
                              label: saveLabel,
                              icon: saveIcon,
                              isLoading: _isSaving,
                              onPressed: _isSaved ? null : _handleSave,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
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
              fontFeatures: const [FontFeature.tabularFigures()],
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
