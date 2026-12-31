import 'package:material_ui/material_ui.dart';

import '../models/category_item.dart';
import '../models/learning_module.dart';
import '../models/quiz_models.dart';
import '../models/scheme_model.dart';
import '../models/service_procedure_model.dart';
import '../screens/app_shell.dart';
import '../screens/application_guidance_screen.dart';
import '../screens/category_schemes_screen.dart';
import '../screens/documents_guide_screen.dart';
import '../screens/eligibility_guide_screen.dart';
import '../screens/faq_screen.dart';
import '../screens/learning_detail_screen.dart';
import '../screens/learning_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/practical_examples_screen.dart';
import '../screens/quiz_results_screen.dart';
import '../screens/quiz_session_screen.dart';
import '../screens/reference_screen.dart';
import '../screens/saved_items_screen.dart';
import '../screens/scheme_categories_screen.dart';
import '../screens/scheme_detail_screen.dart';
import '../screens/search_screen.dart';
import '../screens/service_detail_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/splash_screen.dart';
import '../screens/step_guidance_screen.dart';
import '../screens/welcome_screen.dart';
import 'app_routes.dart';

abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return _fadeRoute(settings, const SplashScreen());

      case AppRoutes.welcome:
        return _fadeRoute(
          settings,
          const WelcomeScreen(),
          duration: const Duration(milliseconds: 450),
        );

      case AppRoutes.onboarding:
        return _fadeRoute(
          settings,
          const OnboardingScreen(),
          duration: const Duration(milliseconds: 350),
        );

      case AppRoutes.home:
        return _fadeRoute(
          settings,
          const AppShell(),
          duration: const Duration(milliseconds: 350),
        );

      case AppRoutes.categories:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const SchemeCategoriesScreen(),
        );

      case AppRoutes.categorySchemes:
        final args = settings.arguments;
        if (args is CategoryItem) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => CategorySchemesScreen(category: args),
          );
        }
        return _missingRoute('Category details unavailable.');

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

      case AppRoutes.reference:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ReferenceScreen(),
        );

      case AppRoutes.eligibility:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const EligibilityGuideScreen(),
        );

      case AppRoutes.guidance:
        final args = settings.arguments;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => StepGuidanceScreen(
            initialServiceId: args is String ? args : null,
          ),
        );

      case AppRoutes.documents:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const DocumentsGuideScreen(),
        );

      case AppRoutes.applicationGuidance:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ApplicationGuidanceScreen(),
        );

      case AppRoutes.examples:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const PracticalExamplesScreen(),
        );

      case AppRoutes.faq:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const FaqScreen(),
        );

      case AppRoutes.learning:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const LearningScreen(),
        );

      case AppRoutes.learningDetail:
        final args = settings.arguments;
        if (args is Map<String, dynamic> &&
            args['topic'] is LearningTopic &&
            args['index'] is int) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => LearningDetailScreen(
              topic: args['topic'] as LearningTopic,
              topicIndex: args['index'] as int,
            ),
          );
        }
        return _missingRoute('Learning topic unavailable.');

      case AppRoutes.quizSession:
        final args = settings.arguments;
        if (args is QuizTopic) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => QuizSessionScreen(topic: args),
          );
        }
        return _missingRoute('Quiz unavailable.');

      case AppRoutes.quizResults:
        final args = settings.arguments;
        if (args is QuizResultsArgs) {
          return MaterialPageRoute<String>(
            settings: settings,
            builder: (_) => QuizResultsScreen(
              topic: args.topic,
              selectedAnswers: args.selectedAnswers,
            ),
          );
        }
        return _missingRoute('Quiz results unavailable.');

      case AppRoutes.settings:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const SettingsScreen(),
        );

      default:
        return _missingRoute('Route "${settings.name}" not found.');
    }
  }

  static Route<void> _fadeRoute(
    RouteSettings settings,
    Widget page, {
    Duration duration = const Duration(milliseconds: 300),
  }) {
    return PageRouteBuilder<void>(
      settings: settings,
      transitionDuration: duration,
      reverseTransitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (_, _, _) => page,
      transitionsBuilder: (_, animation, _, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
          child: child,
        );
      },
    );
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
