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

  /// Defaults to light mode so BENIVO opens with its signature blue-and-white theme.
  ThemeMode loadThemeMode() {
    final stored = _prefs.getString(AppConstants.themeModeKey);
    return switch (stored) {
      'system' => ThemeMode.system,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.light,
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

  double loadTextScale() {
    final stored = _prefs.getDouble(AppConstants.textScaleKey);
    if (stored == null || stored < 0.9 || stored > 1.35) {
      return 1.0;
    }
    return stored;
  }

  Future<void> saveTextScale(double scale) async {
    await _prefs.setDouble(AppConstants.textScaleKey, scale);
  }

  String loadLanguageCode() {
    return _prefs.getString(AppConstants.languageKey) ?? 'en';
  }

  Future<void> saveLanguageCode(String code) async {
    await _prefs.setString(AppConstants.languageKey, code);
  }

  bool loadOnboardingCompleted() {
    return _prefs.getBool(AppConstants.hasCompletedOnboardingKey) ?? false;
  }

  Future<void> saveOnboardingCompleted(bool value) async {
    await _prefs.setBool(AppConstants.hasCompletedOnboardingKey, value);
  }

  Set<String> loadStringSet(String key) {
    return (_prefs.getStringList(key) ?? const <String>[]).toSet();
  }

  Future<void> saveStringSet(String key, Set<String> values) async {
    await _prefs.setStringList(key, values.toList()..sort());
  }

  List<String> loadStringList(String key) {
    return _prefs.getStringList(key) ?? const <String>[];
  }

  Future<void> saveStringList(String key, List<String> values) async {
    await _prefs.setStringList(key, values);
  }
}
