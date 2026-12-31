import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Reusable BENIVO emblem pairing a civic pillar icon with a small checkmark badge.
class BenivoLogo extends StatelessWidget {
  const BenivoLogo({
    super.key,
    this.size = 88,
    this.onDarkBackground = false,
  });

  final double size;
  final bool onDarkBackground;

  @override
  Widget build(BuildContext context) {
    final radius = size * 0.28;
    final badgeSize = size * 0.34;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: onDarkBackground ? Colors.white : null,
              gradient: onDarkBackground
                  ? null
                  : const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColors.primaryBlue, AppColors.accentSky],
                    ),
              borderRadius: BorderRadius.circular(radius),
              boxShadow: [
                BoxShadow(
                  color: (onDarkBackground ? Colors.black : AppColors.primaryBlue)
                      .withValues(alpha: onDarkBackground ? 0.18 : 0.28),
                  blurRadius: size * 0.24,
                  offset: Offset(0, size * 0.08),
                ),
              ],
            ),
            child: Icon(
              Icons.account_balance_rounded,
              size: size * 0.52,
              color: onDarkBackground ? AppColors.primaryBlue : Colors.white,
            ),
          ),
          Positioned(
            right: -size * 0.04,
            bottom: -size * 0.04,
            child: Container(
              width: badgeSize,
              height: badgeSize,
              decoration: BoxDecoration(
                color: onDarkBackground ? AppColors.accentSky : AppColors.successGreen,
                shape: BoxShape.circle,
                border: Border.all(
                  color: onDarkBackground ? AppColors.primaryBlueDark : Colors.white,
                  width: size * 0.035,
                ),
              ),
              child: Icon(
                Icons.check_rounded,
                size: badgeSize * 0.6,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
