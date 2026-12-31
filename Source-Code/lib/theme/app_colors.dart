import 'package:material_ui/material_ui.dart';

/// Professional blue-and-white palette crafted for high contrast and clarity
/// across all age groups, with a calm navy companion dark theme.
abstract final class AppColors {
  // Primary civic blues
  static const Color primaryBlue = Color(0xFF1565C0); // Royal civic blue
  static const Color primaryBlueDark = Color(0xFF0D47A1); // Deep anchor blue
  static const Color accentSky = Color(0xFF0284C7); // Crisp sky blue
  static const Color softBlueTint = Color(0xFFEAF2FD); // Gentle icon tile fill
  static const Color lightBlueHighlight = Color(0xFFD6E6FB); // Selected indicator

  // Light (Blue & White) surfaces
  static const Color lightBackground = Color(0xFFF4F8FC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceAlt = Color(0xFFEEF4FB);
  static const Color lightOutline = Color(0xFFD6E1EE);
  static const Color lightInk = Color(0xFF0F2942);
  static const Color lightInkMuted = Color(0xFF4A607A);

  // Dark (Deep Navy) companion surfaces
  static const Color darkBackground = Color(0xFF0B1523);
  static const Color darkSurface = Color(0xFF132238);
  static const Color darkSurfaceAlt = Color(0xFF1B2E48);
  static const Color darkOutline = Color(0xFF28405E);
  static const Color darkPrimaryBlue = Color(0xFF64B5F6);
  static const Color darkInk = Color(0xFFF1F6FC);
  static const Color darkInkMuted = Color(0xFFA9BDD4);

  // Friendly semantic accents for categories & status badges
  static const Color educationBlue = Color(0xFF1E88E5);
  static const Color healthTeal = Color(0xFF0288D1);
  static const Color housingIndigo = Color(0xFF3949AB);
  static const Color identitySlate = Color(0xFF0077B6);
  static const Color livelihoodCyan = Color(0xFF039BE5);
  static const Color successGreen = Color(0xFF1B8A5A);
}
