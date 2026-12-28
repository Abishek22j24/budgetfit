import 'package:flutter/material.dart';

import '../widgets/empty_state_view.dart';

class CalculateScreen extends StatelessWidget {
  const CalculateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyStateView(
      icon: Icons.calculate_outlined,
      title: 'Calculate Food Cost Ratio',
      description:
          'Enter your monthly household income along with groceries and dining '
          'expenses in Indian Rupees (₹) to compute your food cost ratio.',
    );
  }
}
