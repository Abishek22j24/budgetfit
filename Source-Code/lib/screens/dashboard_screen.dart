import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';
import '../utils/responsive_padding.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/dashboard_summary_grid.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/section_heading.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const double _maxDashboardWidth = 1040;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: ResponsivePadding.screen(context),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _maxDashboardWidth),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DashboardHeader(),
              SizedBox(height: AppSpacing.lg),
              SectionHeading(
                title: 'Financial Summary',
                subtitle: 'Calculated from your latest monthly inputs',
              ),
              SizedBox(height: AppSpacing.sm),
              DashboardSummaryGrid(),
              SizedBox(height: AppSpacing.xl),
              EmptyStateView(
                icon: Icons.analytics_outlined,
                title: 'No Calculations Yet',
                description:
                    'Use the Calculate tab to enter your monthly household '
                    'income, groceries, and dining expenses.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
