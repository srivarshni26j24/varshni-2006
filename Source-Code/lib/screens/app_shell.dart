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
        key: const ValueKey('tab-home'),
        onExploreSchemes: ({String? categoryId}) => _openTab(
          1,
          schemeCategory: categoryId ?? AppConstants.categoryAll,
        ),
        onExploreServices: () => _openTab(2),
        onOpenSearch: () => Navigator.of(context).pushNamed(AppRoutes.search),
        onOpenSaved: () => Navigator.of(context).pushNamed(AppRoutes.savedItems),
      ),
      SchemesScreen(
        key: const ValueKey('tab-schemes'),
        selectedCategoryId: _selectedSchemeCategory,
        onCategoryChanged: (categoryId) => setState(() => _selectedSchemeCategory = categoryId),
      ),
      const ServicesScreen(key: ValueKey('tab-services')),
      const ReferenceScreen(key: ValueKey('tab-reference')),
    ];

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 240),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) {
          final offset = Tween<Offset>(
            begin: const Offset(0, 0.02),
            end: Offset.zero,
          ).animate(animation);
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(position: offset, child: child),
          );
        },
        child: destinations[_selectedIndex],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Theme.of(context).dividerColor, width: 1),
          ),
        ),
        child: NavigationBar(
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
      ),
    );
  }
}
