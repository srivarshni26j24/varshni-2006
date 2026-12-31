import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../providers/app_settings_provider.dart';
import '../providers/bookmark_provider.dart';
import '../providers/recently_viewed_provider.dart';
import '../routes/app_routes.dart';
import '../services/app_localizations.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final settings = context.watch<AppSettingsProvider>();
    final bookmarks = context.watch<BookmarkProvider>();
    final recent = context.watch<RecentlyViewedProvider>();
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.titleProfile),
        actions: [
          IconButton(
            tooltip: l10n.settings,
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
                          settings.isGuestMode ? l10n.guestExplorer : l10n.benivoLearner,
                          style: textTheme.titleLarge,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          settings.isGuestMode ? l10n.guestSubtitle : l10n.learnerSubtitle,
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
                  label: l10n.savedGuides,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  icon: Icons.history_rounded,
                  value: '${recent.items.length}',
                  label: l10n.recentlyViewed,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            l10n.yourLibraryPrefs,
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.translate_rounded, color: colors.primary),
                  title: Text(l10n.appLanguageTitle),
                  subtitle: Text('${settings.language.nativeName} (English / தமிழ்)'),
                  trailing: const Icon(Icons.swap_horiz_rounded),
                  onTap: settings.toggleLanguage,
                ),
                const Divider(),
                ListTile(
                  leading: Icon(Icons.bookmarks_outlined, color: colors.primary),
                  title: Text(l10n.t('Saved schemes & services', 'சேமித்த திட்டங்கள் & சேவைகள்')),
                  subtitle: Text(l10n.t('Access bookmarked guides offline', 'சேமித்த வழிகாட்டிகளை ஆஃப்லைனில் காண்க')),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.savedItems),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(Icons.menu_book_outlined, color: colors.primary),
                  title: Text(l10n.t('Quick reference & FAQs', 'விரைவுக் குறிப்பு & கேள்விகள்')),
                  subtitle: Text(l10n.t('Document tips and common questions', 'ஆவணக் குறிப்புகள் & பொதுக் கேள்விகள்')),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.reference),
                ),
                const Divider(),
                ListTile(
                  leading: Icon(Icons.text_fields_rounded, color: colors.primary),
                  title: Text(l10n.t('Theme & reading text size', 'தீம் & வாசிப்பு எழுத்து அளவு')),
                  subtitle: Text(l10n.textScaleLabel(settings.textScale)),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.settings),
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
