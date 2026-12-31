import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/constants/app_constants.dart';
import 'providers/app_settings_provider.dart';
import 'providers/bookmark_provider.dart';
import 'routes/app_router.dart';
import 'routes/app_routes.dart';
import 'services/local_storage_service.dart';
import 'theme/app_theme.dart';

class BenivoApp extends StatelessWidget {
  const BenivoApp({super.key, this.storage});

  final LocalStorageService? storage;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppSettingsProvider(storage: storage)),
        ChangeNotifierProvider(create: (_) => BookmarkProvider(storage: storage)),
      ],
      child: Consumer<AppSettingsProvider>(
        builder: (context, settings, _) {
          return MaterialApp(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: settings.themeMode,
            initialRoute: AppRoutes.home,
            onGenerateRoute: AppRouter.onGenerateRoute,
          );
        },
      ),
    );
  }
}
