import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../providers/app_settings_provider.dart';
import '../providers/bookmark_provider.dart';
import '../providers/recently_viewed_provider.dart';
import '../routes/app_routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final settings = context.watch<AppSettingsProvider>();
    final bookmarks = context.watch<BookmarkProvider>();
    final recent = context.watch<RecentlyViewedProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.settings),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      settings.isGuestMode ? Icons.person_outline_rounded : Icons.person_rounded,
                      size: 32,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          settings.isGuestMode ? 'Guest Explorer' : 'BENIVO Learner',
                          style: textTheme.titleLarge,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          settings.isGuestMode
                              ? 'Exploring freely without an account'
                              : 'Offline progress saved on this device',
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  icon: Icons.bookmarks_outlined,
                  value: '${bookmarks.totalSavedCount}',
                  label: 'Saved guides',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  icon: Icons.history_rounded,
                  value: '${recent.items.length}',
                  label: 'Recently viewed',
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Your library & preferences',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.bookmarks_outlined, color: colors.primary),
                  title: const Text('Saved schemes & services'),
                  subtitle: const Text('Access bookmarked guides offline'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.savedItems),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(Icons.menu_book_outlined, color: colors.primary),
                  title: const Text('Quick reference & FAQs'),
                  subtitle: const Text('Document tips and common questions'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.reference),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(Icons.text_fields_rounded, color: colors.primary),
                  title: const Text('Theme & reading text size'),
                  subtitle: Text('${settings.textScale.label} text • ${settings.themeMode.name} mode'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.settings),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(Icons.auto_awesome_outlined, color: colors.primary),
                  title: const Text('Replay app walkthrough'),
                  subtitle: const Text('View the 3-step BENIVO introduction'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.onboarding),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              '${AppConstants.appName} v${AppConstants.appVersion}',
              style: textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        child: Column(
          children: [
            Icon(icon, color: colors.primary, size: 24),
            const SizedBox(height: 8),
            Text(value, style: textTheme.headlineSmall?.copyWith(color: colors.primary)),
            const SizedBox(height: 2),
            Text(label, style: textTheme.bodySmall, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
