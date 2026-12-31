import 'package:material_ui/material_ui.dart';

/// Brand palette tuned for high-contrast clarity in both light and dark modes.
abstract final class AppColors {
  static const Color primarySeed = Color(0xFF0F4C5C); // Civic teal-navy
  static const Color secondaryAccent = Color(0xFFD97706); // Warm amber accent
  static const Color tertiaryAccent = Color(0xFF2E7D6B); // Calm forest-teal

  static const Color lightBackground = Color(0xFFF6F8F9);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightOutline = Color(0xFFDCE3E7);

  static const Color darkBackground = Color(0xFF0D1417);
  static const Color darkSurface = Color(0xFF152025);
  static const Color darkOutline = Color(0xFF25353C);
}
