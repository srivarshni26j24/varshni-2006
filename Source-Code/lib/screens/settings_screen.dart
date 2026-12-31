import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../providers/app_settings_provider.dart';
import '../routes/app_routes.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<AppSettingsProvider>();
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Text(
            'Display & readability',
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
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
                      Text('App theme', style: textTheme.titleMedium),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Blue & white Light theme is recommended for bright readability.',
                    style: textTheme.bodySmall,
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<ThemeMode>(
                      segments: const [
                        ButtonSegment(
                          value: ThemeMode.light,
                          icon: Icon(Icons.light_mode_outlined),
                          label: Text('Light'),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          icon: Icon(Icons.dark_mode_outlined),
                          label: Text('Dark'),
                        ),
                        ButtonSegment(
                          value: ThemeMode.system,
                          icon: Icon(Icons.brightness_auto_outlined),
                          label: Text('System'),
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
                      Text('Reading text size', style: textTheme.titleMedium),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Make text larger for more comfortable reading across all screens.',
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
                              label: Text(scale.label),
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
                      'Preview: Follow these steps to prepare your documents clearly.',
                      style: textTheme.bodyMedium?.copyWith(color: colors.onPrimaryContainer),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'About',
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.account_balance_rounded, color: colors.primary),
                  title: const Text(AppConstants.appName),
                  subtitle: const Text(AppConstants.appTagline),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(Icons.tag_rounded, color: colors.primary),
                  title: const Text('Version'),
                  subtitle: const Text(AppConstants.appVersion),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(Icons.android_rounded, color: colors.primary),
                  title: const Text('Application ID'),
                  subtitle: const Text(AppConstants.appPackageId),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(Icons.auto_awesome_outlined, color: colors.primary),
                  title: const Text('View app walkthrough'),
                  subtitle: const Text('Replay the 3-step BENIVO guide'),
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
