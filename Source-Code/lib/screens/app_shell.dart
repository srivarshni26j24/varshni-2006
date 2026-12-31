import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../models/service_procedure_model.dart';
import '../routes/app_routes.dart';
import '../services/app_localizations.dart';
import 'explore_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'quiz_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;
  ExploreTab _exploreTab = ExploreTab.schemes;
  String _selectedSchemeCategory = AppConstants.categoryAll;
  ServiceMode? _selectedServiceMode;

  void _openTab(
    int index, {
    ExploreTab? exploreTab,
    String? schemeCategory,
  }) {
    setState(() {
      _selectedIndex = index;
      if (exploreTab != null) {
        _exploreTab = exploreTab;
      }
      if (schemeCategory != null) {
        _selectedSchemeCategory = schemeCategory;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final destinations = <Widget>[
      HomeScreen(
        key: const ValueKey('tab-home'),
        onExploreSchemes: ({String? categoryId}) => _openTab(
          1,
          exploreTab: ExploreTab.schemes,
          schemeCategory: categoryId ?? AppConstants.categoryAll,
        ),
        onExploreServices: () => _openTab(
          1,
          exploreTab: ExploreTab.services,
        ),
        onOpenQuiz: () => _openTab(2),
        onOpenSearch: () => Navigator.of(context).pushNamed(AppRoutes.search),
        onOpenSaved: () => Navigator.of(context).pushNamed(AppRoutes.savedItems),
        onOpenReference: () => Navigator.of(context).pushNamed(AppRoutes.reference),
      ),
      ExploreScreen(
        key: const ValueKey('tab-explore'),
        activeTab: _exploreTab,
        onTabChanged: (tab) => setState(() => _exploreTab = tab),
        selectedCategoryId: _selectedSchemeCategory,
        onCategoryChanged: (categoryId) => setState(() => _selectedSchemeCategory = categoryId),
        selectedMode: _selectedServiceMode,
        onModeChanged: (mode) => setState(() => _selectedServiceMode = mode),
      ),
      const QuizScreen(key: ValueKey('tab-quiz')),
      const ProfileScreen(key: ValueKey('tab-profile')),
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
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home_rounded),
              label: l10n.navHome,
            ),
            NavigationDestination(
              icon: const Icon(Icons.explore_outlined),
              selectedIcon: const Icon(Icons.explore_rounded),
              label: l10n.navExplore,
            ),
            NavigationDestination(
              icon: const Icon(Icons.quiz_outlined),
              selectedIcon: const Icon(Icons.quiz_rounded),
              label: l10n.navQuiz,
            ),
            NavigationDestination(
              icon: const Icon(Icons.person_outline_rounded),
              selectedIcon: const Icon(Icons.person_rounded),
              label: l10n.navProfile,
            ),
          ],
        ),
      ),
    );
  }
}
