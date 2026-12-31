import 'package:material_ui/material_ui.dart';

import '../services/local_storage_service.dart';

class AppSettingsProvider extends ChangeNotifier {
  AppSettingsProvider({LocalStorageService? storage})
      : _storage = storage,
        _themeMode = storage?.loadThemeMode() ?? ThemeMode.system;

  final LocalStorageService? _storage;
  ThemeMode _themeMode;

  ThemeMode get themeMode => _themeMode;

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    await _storage?.saveThemeMode(mode);
  }
}
