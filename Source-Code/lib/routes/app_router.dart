import 'package:material_ui/material_ui.dart';

import '../models/scheme_model.dart';
import '../models/service_procedure_model.dart';
import '../screens/app_shell.dart';
import '../screens/saved_items_screen.dart';
import '../screens/scheme_detail_screen.dart';
import '../screens/search_screen.dart';
import '../screens/service_detail_screen.dart';
import '../screens/settings_screen.dart';
import 'app_routes.dart';

abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const AppShell(),
        );

      case AppRoutes.schemeDetail:
        final args = settings.arguments;
        if (args is GovernmentScheme) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => SchemeDetailScreen(scheme: args),
          );
        }
        return _missingRoute('Scheme details unavailable.');

      case AppRoutes.serviceDetail:
        final args = settings.arguments;
        if (args is ServiceProcedure) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => ServiceDetailScreen(service: args),
          );
        }
        return _missingRoute('Service procedure details unavailable.');

      case AppRoutes.search:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const SearchScreen(),
        );

      case AppRoutes.savedItems:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const SavedItemsScreen(),
        );

      case AppRoutes.settings:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const SettingsScreen(),
        );

      default:
        return _missingRoute('Route "${settings.name}" not found.');
    }
  }

  static Route<void> _missingRoute(String message) {
    return MaterialPageRoute<void>(
      builder: (context) => Scaffold(
        appBar: AppBar(title: const Text('Page unavailable')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.explore_off_outlined, size: 48),
                const SizedBox(height: 12),
                Text(message, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
                  child: const Text('Return home'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
