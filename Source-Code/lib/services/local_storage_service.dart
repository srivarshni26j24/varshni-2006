import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';

/// Offline-first wrapper around SharedPreferences for user preferences and saved items.
class LocalStorageService {
  LocalStorageService(this._prefs);

  final SharedPreferences _prefs;

  static Future<LocalStorageService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return LocalStorageService(prefs);
  }

  ThemeMode loadThemeMode() {
    final stored = _prefs.getString(AppConstants.themeModeKey);
    return switch (stored) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await _prefs.setString(AppConstants.themeModeKey, value);
  }

  Set<String> loadStringSet(String key) {
    return (_prefs.getStringList(key) ?? const <String>[]).toSet();
  }

  Future<void> saveStringSet(String key, Set<String> values) async {
    await _prefs.setStringList(key, values.toList()..sort());
  }
}
