import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/food_cost_record.dart';
import '../services/calculation_storage_service.dart';
import '../services/database_service.dart';
import '../theme/app_spacing.dart';
import '../utils/date_formatter.dart';
import '../utils/responsive_padding.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/dashboard_summary_grid.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/primary_button.dart';
import '../widgets/secondary_button.dart';
import '../widgets/section_heading.dart';
import 'calculation_result_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    this.refreshToken = 0,
    this.onStartCalculation,
  });

  final int refreshToken;
  final VoidCallback? onStartCalculation;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  FoodCostRecord? _latestRecord;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadLatestRecord(showLoader: true);
  }

  @override
  void didUpdateWidget(covariant DashboardScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.refreshToken != oldWidget.refreshToken) {
      _loadLatestRecord(showLoader: false);
    }
  }

  Future<void> _loadLatestRecord({bool showLoader = false}) async {
    if (showLoader && !_isLoading && mounted) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
    }

    try {
      final records = await DatabaseService.instance.getAllRecords();
      if (!mounted) {
        return;
      }
      setState(() {
        _latestRecord = records.isEmpty ? null : records.first;
        _isLoading = false;
        _errorMessage = null;
      });
    } on DatabaseStorageException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isLoading = false;
        _errorMessage = error.message;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isLoading = false;
        _errorMessage =
            'Unable to load dashboard summary right now. Please try again.';
      });
    }
  }

  void _openLatestDetails(FoodCostRecord record) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CalculationResultScreen(
          result: record.toResult(),
          isAlreadySaved: true,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final latest = _latestRecord;
    final subtitle = latest != null
        ? 'Updated ${DateFormatter.formatShortDateTime(latest.calculatedAt)}'
        : 'Showing zero values until a calculation is saved';

    return RefreshIndicator(
      onRefresh: () => _loadLatestRecord(showLoader: false),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: ResponsivePadding.screen(context),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
            maxWidth: AppConstants.maxDashboardWidth,
          ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const DashboardHeader(),
                const SizedBox(height: AppSpacing.lg),
                SectionHeading(
                  title: 'Financial Summary',
                  subtitle: subtitle,
                ),
                const SizedBox(height: AppSpacing.sm),
                DashboardSummaryGrid(
                  monthlyIncome: latest?.monthlyIncome ?? 0,
                  totalFoodExpenditure: latest?.totalFoodExpenditure ?? 0,
                  foodCostRatio: latest?.foodCostRatio ?? 0,
                  remainingIncome: latest?.remainingIncome ?? 0,
                ),
                const SizedBox(height: AppSpacing.lg),
                if (_isLoading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (_errorMessage != null)
                  EmptyStateView(
                    icon: Icons.error_outline,
                    title: 'Could Not Refresh Summary',
                    description: _errorMessage!,
                    actionLabel: 'Retry',
                    actionIcon: Icons.refresh_outlined,
                    onAction: () => _loadLatestRecord(showLoader: true),
                  )
                else if (latest == null)
                  EmptyStateView(
                    icon: Icons.analytics_outlined,
                    title: 'No Saved Calculations Yet',
                    description:
                        'Enter your monthly household income, groceries, and '
                        'dining expenses to calculate and save your food cost '
                        'ratio.',
                    actionLabel: widget.onStartCalculation != null
                        ? 'Calculate Food Cost'
                        : null,
                    actionIcon: Icons.calculate_outlined,
                    onAction: widget.onStartCalculation,
                  )
                else
                  _DashboardActions(
                    onCalculate: widget.onStartCalculation,
                    onViewDetails: () => _openLatestDetails(latest),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DashboardActions extends StatelessWidget {
  const _DashboardActions({
    required this.onCalculate,
    required this.onViewDetails,
  });

  final VoidCallback? onCalculate;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 460;

        if (isCompact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (onCalculate != null) ...[
                PrimaryButton(
                  label: 'Calculate Food Cost',
                  icon: Icons.calculate_outlined,
                  isExpanded: true,
                  onPressed: onCalculate,
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              SecondaryButton(
                label: 'View Full Breakdown',
                icon: Icons.pie_chart_outline,
                isExpanded: true,
                onPressed: onViewDetails,
              ),
            ],
          );
        }

        return Row(
          children: [
            Expanded(
              child: SecondaryButton(
                label: 'View Full Breakdown',
                icon: Icons.pie_chart_outline,
                onPressed: onViewDetails,
              ),
            ),
            if (onCalculate != null) ...[
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                flex: 2,
                child: PrimaryButton(
                  label: 'Calculate Food Cost',
                  icon: Icons.calculate_outlined,
                  onPressed: onCalculate,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
