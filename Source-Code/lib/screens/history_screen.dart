import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state_view.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyStateView(
      icon: Icons.history_outlined,
      title: 'Calculation History',
      description:
          'Saved monthly household food cost ratio records will be listed '
          'here for quick review.',
    );
  }
}
