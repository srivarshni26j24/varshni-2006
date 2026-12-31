import 'package:material_ui/material_ui.dart';

import '../services/local_storage_service.dart';

enum AppTextScale {
  standard(1.0, 'Normal'),
  comfortable(1.12, 'Medium'),
  large(1.24, 'Large');

  const AppTextScale(this.factor, this.label);
  final double factor;
  final String label;

  static AppTextScale fromFactor(double factor) {
    if (factor >= 1.2) return AppTextScale.large;
    if (factor >= 1.08) return AppTextScale.comfortable;
    return AppTextScale.standard;
  }
}

class AppSettingsProvider extends ChangeNotifier {
  AppSettingsProvider({LocalStorageService? storage})
      : _storage = storage,
        _themeMode = storage?.loadThemeMode() ?? ThemeMode.light,
        _textScale = AppTextScale.fromFactor(storage?.loadTextScale() ?? 1.0),
        _hasCompletedOnboarding = storage?.loadOnboardingCompleted() ?? false;

  final LocalStorageService? _storage;
  ThemeMode _themeMode;
  AppTextScale _textScale;
  bool _hasCompletedOnboarding;
  bool _isGuestMode = false;

  ThemeMode get themeMode => _themeMode;
  AppTextScale get textScale => _textScale;
  bool get hasCompletedOnboarding => _hasCompletedOnboarding;
  bool get isGuestMode => _isGuestMode;

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    await _storage?.saveThemeMode(mode);
  }

  Future<void> setTextScale(AppTextScale scale) async {
    if (_textScale == scale) return;
    _textScale = scale;
    notifyListeners();
    await _storage?.saveTextScale(scale.factor);
  }

  void setGuestMode(bool value) {
    if (_isGuestMode == value) return;
    _isGuestMode = value;
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    if (_hasCompletedOnboarding) return;
    _hasCompletedOnboarding = true;
    notifyListeners();
    await _storage?.saveOnboardingCompleted(true);
  }
}
