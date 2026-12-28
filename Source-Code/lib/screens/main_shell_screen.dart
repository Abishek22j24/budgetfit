import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import 'about_screen.dart';
import 'calculate_screen.dart';
import 'dashboard_screen.dart';
import 'history_screen.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  int _dataVersion = 0;

  late final AnimationController _tabTransitionController;
  late final Animation<double> _tabFadeAnimation;

  static const int _dashboardTabIndex = 0;
  static const int _calculateTabIndex = 1;
  static const int _historyTabIndex = 2;

  static const List<String> _titles = [
    AppConstants.appName,
    'Calculate',
    'History',
    'About',
  ];

  static const List<NavigationDestination> _destinations = [
    NavigationDestination(
      icon: Icon(Icons.dashboard_outlined),
      selectedIcon: Icon(Icons.dashboard),
      label: 'Dashboard',
    ),
    NavigationDestination(
      icon: Icon(Icons.calculate_outlined),
      selectedIcon: Icon(Icons.calculate),
      label: 'Calculate',
    ),
    NavigationDestination(
      icon: Icon(Icons.history_outlined),
      selectedIcon: Icon(Icons.history),
      label: 'History',
    ),
    NavigationDestination(
      icon: Icon(Icons.info_outline),
      selectedIcon: Icon(Icons.info),
      label: 'About',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabTransitionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 180),
      value: 1,
    );
    _tabFadeAnimation = CurvedAnimation(
      parent: _tabTransitionController,
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _tabTransitionController.dispose();
    super.dispose();
  }

  void _onDataChanged() {
    setState(() {
      _dataVersion++;
    });
  }

  void _onDestinationSelected(int index) {
    if (index == _currentIndex) {
      return;
    }
    setState(() {
      _currentIndex = index;
      if (index == _dashboardTabIndex || index == _historyTabIndex) {
        _dataVersion++;
      }
    });
    _tabTransitionController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      DashboardScreen(
        refreshToken: _dataVersion,
        onStartCalculation: () => _onDestinationSelected(_calculateTabIndex),
      ),
      CalculateScreen(onRecordSaved: _onDataChanged),
      HistoryScreen(
        refreshToken: _dataVersion,
        onStartCalculation: () => _onDestinationSelected(_calculateTabIndex),
        onDataChanged: _onDataChanged,
      ),
      const AboutScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
      ),
      body: SafeArea(
        child: FadeTransition(
          opacity: _tabFadeAnimation,
          child: IndexedStack(
            index: _currentIndex,
            children: screens,
          ),
        ),
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: _onDestinationSelected,
          destinations: _destinations,
        ),
      ),
    );
  }
}
