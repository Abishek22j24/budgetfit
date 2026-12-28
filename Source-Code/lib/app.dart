import 'package:material_ui/material_ui.dart';

import 'core/app_constants.dart';
import 'screens/main_shell_screen.dart';
import 'theme/app_theme.dart';

class BudgetFitApp extends StatelessWidget {
  const BudgetFitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: const MainShellScreen(),
    );
  }
}
