import 'package:flutter/material.dart';

import '../widgets/empty_state_view.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyStateView(
      icon: Icons.dashboard_outlined,
      title: 'Dashboard',
      description:
          'Your monthly total food expenditure, food cost ratio, remaining '
          'income, and expense breakdown will appear here.',
    );
  }
}
