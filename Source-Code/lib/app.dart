import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/constants/app_constants.dart';
import 'providers/app_settings_provider.dart';
import 'providers/bookmark_provider.dart';
import 'providers/recently_viewed_provider.dart';
import 'routes/app_router.dart';
import 'routes/app_routes.dart';
import 'services/local_storage_service.dart';
import 'theme/app_theme.dart';

class BenivoApp extends StatelessWidget {
  const BenivoApp({
    super.key,
    this.storage,
    this.initialRoute = AppRoutes.splash,
  });

  final LocalStorageService? storage;
  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppSettingsProvider(storage: storage)),
        ChangeNotifierProvider(create: (_) => BookmarkProvider(storage: storage)),
        ChangeNotifierProvider(create: (_) => RecentlyViewedProvider(storage: storage)),
      ],
      child: Consumer<AppSettingsProvider>(
        builder: (context, settings, _) {
          return MaterialApp(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            locale: settings.language.locale,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: settings.themeMode,
            initialRoute: initialRoute,
            onGenerateRoute: AppRouter.onGenerateRoute,
            builder: (context, child) {
              final mediaQuery = MediaQuery.of(context);
              final systemScale = mediaQuery.textScaler.scale(1.0);
              final combined = (systemScale * settings.textScale.factor).clamp(0.9, 1.5);
              return MediaQuery(
                data: mediaQuery.copyWith(textScaler: TextScaler.linear(combined)),
                child: child ?? const SizedBox.shrink(),
              );
            },
          );
        },
      ),
    );
  }
}
