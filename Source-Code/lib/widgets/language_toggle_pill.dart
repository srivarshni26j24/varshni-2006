import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/app_settings_provider.dart';

/// Compact one-tap English / தமிழ் toggle button for headers.
class LanguageTogglePill extends StatelessWidget {
  const LanguageTogglePill({
    super.key,
    this.onDarkBackground = false,
  });

  final bool onDarkBackground;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final settings = context.watch<AppSettingsProvider>();
    final isTamil = settings.language.isTamil;

    return Tooltip(
      message: isTamil ? 'Switch to English' : 'தமிழுக்கு மாற்று',
      child: Material(
        color: onDarkBackground
            ? Colors.white.withValues(alpha: 0.18)
            : colors.surface,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: settings.toggleLanguage,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: onDarkBackground
                    ? Colors.white.withValues(alpha: 0.35)
                    : Theme.of(context).dividerColor,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.translate_rounded,
                  size: 17,
                  color: onDarkBackground ? Colors.white : colors.primary,
                ),
                const SizedBox(width: 5),
                Text(
                  isTamil ? 'EN' : 'த',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: onDarkBackground ? Colors.white : colors.primary,
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
