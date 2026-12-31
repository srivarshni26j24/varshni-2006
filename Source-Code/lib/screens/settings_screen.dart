import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../providers/app_settings_provider.dart';
import '../routes/app_routes.dart';
import '../services/app_localizations.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<AppSettingsProvider>();
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.titleSettings)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Text(
            l10n.displayAndReadability,
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),

          // Language selector card (English / தமிழ்)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.translate_rounded, color: colors.primary),
                      const SizedBox(width: 10),
                      Text(l10n.appLanguageTitle, style: textTheme.titleMedium),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.appLanguageDesc,
                    style: textTheme.bodySmall,
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<AppLanguage>(
                      segments: AppLanguage.values
                          .map(
                            (lang) => ButtonSegment<AppLanguage>(
                              value: lang,
                              label: Text(lang.nativeName),
                            ),
                          )
                          .toList(),
                      selected: {settings.language},
                      onSelectionChanged: (selection) {
                        settings.setLanguage(selection.first);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.palette_outlined, color: colors.primary),
                      const SizedBox(width: 10),
                      Text(l10n.appThemeTitle, style: textTheme.titleMedium),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.appThemeDesc,
                    style: textTheme.bodySmall,
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<ThemeMode>(
                      segments: [
                        ButtonSegment(
                          value: ThemeMode.light,
                          icon: const Icon(Icons.light_mode_outlined),
                          label: Text(l10n.lightTheme),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          icon: const Icon(Icons.dark_mode_outlined),
                          label: Text(l10n.darkTheme),
                        ),
                        ButtonSegment(
                          value: ThemeMode.system,
                          icon: const Icon(Icons.brightness_auto_outlined),
                          label: Text(l10n.systemTheme),
                        ),
                      ],
                      selected: {settings.themeMode},
                      onSelectionChanged: (selection) {
                        settings.setThemeMode(selection.first);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.text_fields_rounded, color: colors.primary),
                      const SizedBox(width: 10),
                      Text(l10n.readingTextSize, style: textTheme.titleMedium),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.readingTextSizeDesc,
                    style: textTheme.bodySmall,
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<AppTextScale>(
                      segments: AppTextScale.values
                          .map(
                            (scale) => ButtonSegment<AppTextScale>(
                              value: scale,
                              label: Text(l10n.textScaleLabel(scale)),
                            ),
                          )
                          .toList(),
                      selected: {settings.textScale},
                      onSelectionChanged: (selection) {
                        settings.setTextScale(selection.first);
                      },
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colors.primaryContainer.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      l10n.textSizePreview,
                      style: textTheme.bodyMedium?.copyWith(color: colors.onPrimaryContainer),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            l10n.aboutTitle,
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.account_balance_rounded, color: colors.primary),
                  title: const Text(AppConstants.appName),
                  subtitle: Text(l10n.appTagline),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(Icons.tag_rounded, color: colors.primary),
                  title: Text(l10n.versionLabel),
                  subtitle: const Text(AppConstants.appVersion),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(Icons.android_rounded, color: colors.primary),
                  title: Text(l10n.appIdLabel),
                  subtitle: const Text(AppConstants.appPackageId),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(Icons.auto_awesome_outlined, color: colors.primary),
                  title: Text(l10n.replayWalkthrough),
                  subtitle: Text(l10n.replayWalkthroughSub),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.onboarding),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
