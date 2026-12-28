import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/food_cost_interpretation.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../utils/responsive_padding.dart';
import '../widgets/app_tag_wrap.dart';
import '../widgets/brand_badge.dart';
import '../widgets/section_heading.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const List<AppTagItem> _overviewTags = [
    AppTagItem(
      icon: Icons.category_outlined,
      label: AppConstants.appDomain,
    ),
    AppTagItem(
      icon: Icons.currency_rupee,
      label: AppConstants.currencyLabel,
    ),
    AppTagItem(
      icon: Icons.palette_outlined,
      label: AppConstants.designLabel,
    ),
  ];

  static const List<AppTagItem> _techTags = [
    AppTagItem(
      icon: Icons.flutter_dash_outlined,
      label: 'Flutter',
    ),
    AppTagItem(
      icon: Icons.code_outlined,
      label: 'Dart',
    ),
    AppTagItem(
      icon: Icons.storage_outlined,
      label: 'SQLite (sqflite)',
    ),
    AppTagItem(
      icon: Icons.design_services_outlined,
      label: 'Material 3',
    ),
  ];

  static const List<String> _usageSteps = [
    'Open the Calculate tab from the bottom navigation bar.',
    'Enter monthly household income, grocery expenses, and dining expenses in INR (₹).',
    'Tap Calculate to view total food expenditure, food cost ratio, remaining income, and breakdown.',
    'Tap Save Calculation to store the result locally in SQLite.',
    'Review the latest summary on Dashboard or open and manage records in History.',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: ResponsivePadding.screen(context),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppConstants.maxWideContentWidth,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const BrandBadge(
                            icon: Icons.account_balance_wallet_outlined,
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppConstants.appName,
                                  style: theme.textTheme.headlineMedium,
                                ),
                                const SizedBox(height: AppSpacing.xxs),
                                Text(
                                  '${AppConstants.appSubject} · ${AppConstants.appDomain} Domain',
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: colorScheme.secondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        'A lightweight personal finance application that helps '
                        'households measure and track the share of monthly '
                        'income spent on groceries and dining in Indian Rupees (₹).',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      const AppTagWrap(items: _overviewTags),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              const SectionHeading(
                title: 'Project Scope',
                subtitle: 'Problem statement and expected outcome',
              ),
              const SizedBox(height: AppSpacing.sm),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 640;
                  final problemCard = _InfoCard(
                    icon: Icons.help_outline,
                    accentColor: colorScheme.primary,
                    title: 'Problem Statement',
                    body:
                        'Calculate the percentage of monthly household income '
                        'spent on food, including both groceries and dining expenses.',
                  );
                  final outcomeCard = const _InfoCard(
                    icon: Icons.check_circle_outline,
                    accentColor: AppColors.positive,
                    title: 'Expected Outcome',
                    body:
                        'Display total food expenditure, food cost ratio, '
                        'remaining income, and a clear grocery vs. dining '
                        'expense breakdown with local calculation history.',
                  );

                  if (!isWide) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        problemCard,
                        const SizedBox(height: AppSpacing.md),
                        outcomeCard,
                      ],
                    );
                  }

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: problemCard),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(child: outcomeCard),
                    ],
                  );
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              const SectionHeading(
                title: 'Calculation Formulas',
                subtitle: 'Used to compute every household result',
              ),
              const SizedBox(height: AppSpacing.sm),
              Card(
                color: colorScheme.surfaceContainer,
                child: const Padding(
                  padding: EdgeInsets.all(AppSpacing.md + 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _FormulaRow(
                        label: 'Total Food Expenditure',
                        formula: 'Grocery Expenses + Dining Expenses',
                      ),
                      SizedBox(height: AppSpacing.sm),
                      Divider(),
                      SizedBox(height: AppSpacing.sm),
                      _FormulaRow(
                        label: 'Food Cost Ratio (%)',
                        formula:
                            '(Total Food Expenditure ÷ Monthly Income) × 100',
                      ),
                      SizedBox(height: AppSpacing.sm),
                      Divider(),
                      SizedBox(height: AppSpacing.sm),
                      _FormulaRow(
                        label: 'Remaining Income',
                        formula: 'Monthly Income − Total Food Expenditure',
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              const SectionHeading(
                title: 'How to Use',
                subtitle: 'Step-by-step usage instructions',
              ),
              const SizedBox(height: AppSpacing.sm),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md + 4),
                  child: Column(
                    children: [
                      for (var i = 0; i < _usageSteps.length; i++) ...[
                        _StepRow(
                          stepNumber: i + 1,
                          text: _usageSteps[i],
                        ),
                        if (i < _usageSteps.length - 1)
                          const SizedBox(height: AppSpacing.sm + 2),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              const SectionHeading(
                title: 'Technologies Used',
                subtitle: 'Core stack powering BUDGETFIT',
              ),
              const SizedBox(height: AppSpacing.sm),
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(AppSpacing.md + 4),
                  child: AppTagWrap(items: _techTags),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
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
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.accentColor,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final Color accentColor;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md + 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSpacing.xs),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                  ),
                  child: Icon(
                    icon,
                    size: AppSpacing.iconSm + 2,
                    color: accentColor,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              body,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FormulaRow extends StatelessWidget {
  const _FormulaRow({
    required this.label,
    required this.formula,
  });

  final String label;
  final String formula;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: colorScheme.primary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          formula,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.stepNumber,
    required this.text,
  });

  final int stepNumber;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colorScheme.secondaryContainer,
            shape: BoxShape.circle,
          ),
          child: Text(
            '$stepNumber',
            style: theme.textTheme.labelMedium?.copyWith(
              color: colorScheme.onSecondaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
