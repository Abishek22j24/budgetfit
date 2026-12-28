import 'package:flutter/material.dart';

import '../core/app_constants.dart';
import '../theme/app_spacing.dart';
import '../utils/currency_formatter.dart';
import '../utils/responsive_padding.dart';
import '../widgets/app_text_field.dart';
import '../widgets/brand_badge.dart';
import '../widgets/primary_button.dart';
import '../widgets/secondary_button.dart';
import '../widgets/section_heading.dart';

class CalculateScreen extends StatefulWidget {
  const CalculateScreen({super.key});

  @override
  State<CalculateScreen> createState() => _CalculateScreenState();
}

class _CalculateScreenState extends State<CalculateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _incomeController = TextEditingController();
  final _groceryController = TextEditingController();
  final _diningController = TextEditingController();

  @override
  void dispose() {
    _incomeController.dispose();
    _groceryController.dispose();
    _diningController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: ResponsivePadding.screen(context),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppConstants.maxContentWidth,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const BrandBadge(icon: Icons.calculate_outlined),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Food Cost Calculator',
                          style: theme.textTheme.headlineSmall,
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          'Enter monthly household income and food expenses '
                          'in Indian Rupees (${CurrencyFormatter.symbol}).',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SectionHeading(
                          title: 'Monthly Inputs',
                          subtitle: 'All amounts in INR (${CurrencyFormatter.symbol})',
                        ),
                        const SizedBox(height: AppSpacing.md),
                        AppTextField(
                          controller: _incomeController,
                          label: 'Monthly Household Income',
                          hint: 'e.g. 60000',
                          helperText:
                              'Combined monthly take-home income of your household',
                          prefixIcon: Icons.account_balance_outlined,
                          prefixText: '${CurrencyFormatter.symbol} ',
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: AppSpacing.md + 4),
                        AppTextField(
                          controller: _groceryController,
                          label: 'Grocery Expenses',
                          hint: 'e.g. 8500',
                          helperText:
                              'Supermarket, vegetables, dairy, staples, and essentials',
                          prefixIcon: Icons.local_grocery_store_outlined,
                          prefixText: '${CurrencyFormatter.symbol} ',
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: AppSpacing.md + 4),
                        AppTextField(
                          controller: _diningController,
                          label: 'Dining Expenses',
                          hint: 'e.g. 3500',
                          helperText:
                              'Restaurants, cafes, takeaway, and food delivery',
                          prefixIcon: Icons.restaurant_outlined,
                          prefixText: '${CurrencyFormatter.symbol} ',
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          textInputAction: TextInputAction.done,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final isCompact = constraints.maxWidth < 400;

                            if (isCompact) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  PrimaryButton(
                                    label: 'Calculate',
                                    icon: Icons.calculate_outlined,
                                    isExpanded: true,
                                    onPressed: () {},
                                  ),
                                  const SizedBox(height: AppSpacing.sm),
                                  SecondaryButton(
                                    label: 'Reset',
                                    icon: Icons.refresh_outlined,
                                    isExpanded: true,
                                    onPressed: () {},
                                  ),
                                ],
                              );
                            }

                            return Row(
                              children: [
                                Expanded(
                                  child: SecondaryButton(
                                    label: 'Reset',
                                    icon: Icons.refresh_outlined,
                                    onPressed: () {},
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  flex: 2,
                                  child: PrimaryButton(
                                    label: 'Calculate',
                                    icon: Icons.calculate_outlined,
                                    onPressed: () {},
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
                      'Food Cost Ratio = (Grocery + Dining) ÷ Monthly Income '
                      '× 100. Any interpretation shown is illustrative only.',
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
