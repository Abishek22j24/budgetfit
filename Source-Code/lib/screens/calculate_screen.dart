import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../core/app_constants.dart';
import '../services/food_cost_calculator_service.dart';
import '../theme/app_spacing.dart';
import '../utils/currency_formatter.dart';
import '../utils/input_validators.dart';
import '../utils/responsive_padding.dart';
import '../widgets/app_text_field.dart';
import '../widgets/brand_badge.dart';
import '../widgets/primary_button.dart';
import '../widgets/secondary_button.dart';
import '../widgets/section_heading.dart';
import 'calculation_result_screen.dart';

class CalculateScreen extends StatefulWidget {
  const CalculateScreen({
    super.key,
    this.onRecordSaved,
  });

  final VoidCallback? onRecordSaved;

  @override
  State<CalculateScreen> createState() => _CalculateScreenState();
}

class _CalculateScreenState extends State<CalculateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _calculatorService = const FoodCostCalculatorService();
  final _scrollController = ScrollController();

  final _incomeController = TextEditingController();
  final _groceryController = TextEditingController();
  final _diningController = TextEditingController();

  final _incomeFocus = FocusNode();
  final _groceryFocus = FocusNode();
  final _diningFocus = FocusNode();

  bool _hasAttemptedSubmit = false;

  static final List<TextInputFormatter> _currencyFormatters = [
    FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    _incomeController.dispose();
    _groceryController.dispose();
    _diningController.dispose();
    _incomeFocus.dispose();
    _groceryFocus.dispose();
    _diningFocus.dispose();
    super.dispose();
  }

  void _unfocusAll() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  void _handleCalculate() {
    _unfocusAll();

    if (!_hasAttemptedSubmit) {
      setState(() {
        _hasAttemptedSubmit = true;
      });
    }

    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      return;
    }

    final income = InputValidators.parseAmountOrZero(_incomeController.text);
    final groceries =
        InputValidators.parseAmountOrZero(_groceryController.text);
    final dining = InputValidators.parseAmountOrZero(_diningController.text);

    final result = _calculatorService.calculate(
      monthlyIncome: income,
      groceryExpenses: groceries,
      diningExpenses: dining,
    );

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CalculationResultScreen(
          result: result,
          onSaved: widget.onRecordSaved,
        ),
      ),
    );
  }

  void _handleReset() {
    _unfocusAll();
    _incomeController.clear();
    _groceryController.clear();
    _diningController.clear();
    _formKey.currentState?.reset();
    if (_hasAttemptedSubmit) {
      setState(() {
        _hasAttemptedSubmit = false;
      });
    }
    if (_scrollController.hasClients && _scrollController.offset > 0) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _unfocusAll,
      child: SingleChildScrollView(
        controller: _scrollController,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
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
                      autovalidateMode: _hasAttemptedSubmit
                          ? AutovalidateMode.onUserInteraction
                          : AutovalidateMode.disabled,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SectionHeading(
                            title: 'Monthly Inputs',
                            subtitle:
                                'All amounts in INR (${CurrencyFormatter.symbol}), up to 2 decimal places',
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          AppTextField(
                            controller: _incomeController,
                            focusNode: _incomeFocus,
                            label: 'Monthly Household Income (INR) *',
                            hint: 'e.g. 60000.00',
                            helperText:
                                'Required. Combined monthly take-home income of your household',
                            prefixIcon: Icons.account_balance_outlined,
                            prefixText: '${CurrencyFormatter.symbol} ',
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                              signed: false,
                            ),
                            inputFormatters: _currencyFormatters,
                            validator: InputValidators.validateMonthlyIncome,
                            textInputAction: TextInputAction.next,
                            onFieldSubmitted: (_) =>
                                _groceryFocus.requestFocus(),
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          AppTextField(
                            controller: _groceryController,
                            focusNode: _groceryFocus,
                            label: 'Grocery Expenses (INR)',
                            hint: 'e.g. 8500.50',
                            helperText:
                                'Leave blank for ₹0. Supermarket, vegetables, dairy, and staples',
                            prefixIcon: Icons.local_grocery_store_outlined,
                            prefixText: '${CurrencyFormatter.symbol} ',
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                              signed: false,
                            ),
                            inputFormatters: _currencyFormatters,
                            validator: (value) =>
                                InputValidators.validateExpense(
                              value,
                              fieldLabel: 'Grocery expenses',
                            ),
                            textInputAction: TextInputAction.next,
                            onFieldSubmitted: (_) =>
                                _diningFocus.requestFocus(),
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          AppTextField(
                            controller: _diningController,
                            focusNode: _diningFocus,
                            label: 'Dining Expenses (INR)',
                            hint: 'e.g. 3200.00',
                            helperText:
                                'Leave blank for ₹0. Restaurants, cafes, takeaway, and delivery',
                            prefixIcon: Icons.restaurant_outlined,
                            prefixText: '${CurrencyFormatter.symbol} ',
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                              signed: false,
                            ),
                            inputFormatters: _currencyFormatters,
                            validator: (value) =>
                                InputValidators.validateExpense(
                              value,
                              fieldLabel: 'Dining expenses',
                            ),
                            textInputAction: TextInputAction.done,
                            onFieldSubmitted: (_) => _handleCalculate(),
                          ),
                          const SizedBox(height: AppSpacing.xl),
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final isCompact = constraints.maxWidth < 400;

                              if (isCompact) {
                                return Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    PrimaryButton(
                                      label: 'Calculate',
                                      icon: Icons.calculate_outlined,
                                      isExpanded: true,
                                      onPressed: _handleCalculate,
                                    ),
                                    const SizedBox(height: AppSpacing.sm),
                                    SecondaryButton(
                                      label: 'Reset',
                                      icon: Icons.refresh_outlined,
                                      isExpanded: true,
                                      onPressed: _handleReset,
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
                                      onPressed: _handleReset,
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                  Expanded(
                                    flex: 2,
                                    child: PrimaryButton(
                                      label: 'Calculate',
                                      icon: Icons.calculate_outlined,
                                      onPressed: _handleCalculate,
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
      ),
    );
  }
}
