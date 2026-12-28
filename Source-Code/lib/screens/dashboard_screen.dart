import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';
import '../utils/responsive_padding.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/empty_state_view.dart';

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
              SizedBox(height: AppSpacing.xl),
              EmptyStateView(
                icon: Icons.dashboard_outlined,
                title: 'No Calculations Yet',
                description:
                    'Your monthly total food expenditure, food cost ratio, '
                    'remaining income, and expense breakdown will appear here.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
