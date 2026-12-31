import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../routes/app_routes.dart';
import 'home_screen.dart';
import 'reference_screen.dart';
import 'schemes_screen.dart';
import 'services_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;
  String _selectedSchemeCategory = AppConstants.categoryAll;

  void _openTab(int index, {String? schemeCategory}) {
    setState(() {
      _selectedIndex = index;
      if (schemeCategory != null) {
        _selectedSchemeCategory = schemeCategory;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(
        onExploreSchemes: ({String? categoryId}) => _openTab(
          1,
          schemeCategory: categoryId ?? AppConstants.categoryAll,
        ),
        onExploreServices: () => _openTab(2),
        onOpenSearch: () => Navigator.of(context).pushNamed(AppRoutes.search),
        onOpenSaved: () => Navigator.of(context).pushNamed(AppRoutes.savedItems),
      ),
      SchemesScreen(
        selectedCategoryId: _selectedSchemeCategory,
        onCategoryChanged: (categoryId) => setState(() => _selectedSchemeCategory = categoryId),
      ),
      const ServicesScreen(),
      const ReferenceScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: destinations,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => _openTab(index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_balance_outlined),
            selectedIcon: Icon(Icons.account_balance_rounded),
            label: 'Schemes',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment_rounded),
            label: 'Services',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Reference',
          ),
        ],
      ),
    );
  }
}
