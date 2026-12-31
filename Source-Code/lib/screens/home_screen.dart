import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../providers/app_settings_provider.dart';
import '../providers/bookmark_provider.dart';
import '../routes/app_routes.dart';
import '../services/seed_catalog_service.dart';
import '../theme/app_colors.dart';
import '../widgets/benivo_logo.dart';
import '../widgets/scheme_card.dart';
import '../widgets/service_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onExploreSchemes,
    required this.onExploreServices,
    required this.onOpenSearch,
    required this.onOpenSaved,
  });

  final void Function({String? categoryId}) onExploreSchemes;
  final VoidCallback onExploreServices;
  final VoidCallback onOpenSearch;
  final VoidCallback onOpenSaved;

  static const Map<String, String> _categoryHints = {
    'education': 'Scholarships & aid',
    'health': 'Medical coverage',
    'housing': 'Home assistance',
    'identity': 'IDs & certificates',
    'livelihood': 'Training & jobs',
  };

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isGuest = context.watch<AppSettingsProvider>().isGuestMode;
    final bookmarks = context.watch<BookmarkProvider>();
    final quickCategories = SeedCatalogService.categories
        .where((c) => c.id != AppConstants.categoryAll)
        .toList();
    final featuredScheme = SeedCatalogService.schemes.first;
    final featuredService = SeedCatalogService.services.first;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
        children: [
          Row(
            children: [
              const BenivoLogo(size: 46),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppConstants.appName,
                      style: textTheme.headlineMedium?.copyWith(letterSpacing: 0.4),
                    ),
                    Text(
                      AppConstants.appTagline,
                      style: textTheme.bodySmall,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Saved items',
                onPressed: onOpenSaved,
                style: IconButton.styleFrom(
                  backgroundColor: colors.surface,
                  side: BorderSide(color: Theme.of(context).dividerColor),
                ),
                icon: Badge.count(
                  count: bookmarks.totalSavedCount,
                  isLabelVisible: bookmarks.totalSavedCount > 0,
                  child: const Icon(Icons.bookmarks_outlined),
                ),
              ),
              const SizedBox(width: 6),
              IconButton(
                tooltip: 'Settings',
                onPressed: () => Navigator.of(context).pushNamed(AppRoutes.settings),
                style: IconButton.styleFrom(
                  backgroundColor: colors.surface,
                  side: BorderSide(color: Theme.of(context).dividerColor),
                ),
                icon: const Icon(Icons.settings_outlined),
              ),
            ],
          ),
          const SizedBox(height: 18),
          if (isGuest) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: colors.primaryContainer.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Icon(Icons.person_outline_rounded, size: 18, color: colors.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Exploring as Guest — all schemes and service guides are open.',
                      style: textTheme.bodySmall?.copyWith(color: colors.onPrimaryContainer),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
          ],
          Material(
            color: colors.surface,
            borderRadius: BorderRadius.circular(18),
            child: InkWell(
              onTap: onOpenSearch,
              borderRadius: BorderRadius.circular(18),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Theme.of(context).dividerColor),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: colors.primaryContainer,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.search_rounded, size: 20, color: colors.primary),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Search schemes, documents, or steps...',
                        style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? const [Color(0xFF163D6E), Color(0xFF0E2A4D)]
                    : const [AppColors.primaryBlue, AppColors.primaryBlueDark],
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: isDark
                  ? null
                  : [
                      BoxShadow(
                        color: AppColors.primaryBlue.withValues(alpha: 0.22),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -28,
                  top: -28,
                  child: Container(
                    width: 130,
                    height: 130,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Positioned(
                  right: 36,
                  bottom: -36,
                  child: Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.06),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'EASY FOR ALL AGES',
                          style: textTheme.labelSmall?.copyWith(
                            color: Colors.white,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Clear government guidance, one simple step at a time.',
                        style: textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'See who can apply, which papers to keep ready, and what to do next.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.88),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          FilledButton.icon(
                            onPressed: () => onExploreSchemes(),
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: AppColors.primaryBlueDark,
                            ),
                            icon: const Icon(Icons.account_balance_rounded),
                            label: const Text('Browse schemes'),
                          ),
                          OutlinedButton.icon(
                            onPressed: onExploreServices,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: BorderSide(color: Colors.white.withValues(alpha: 0.65), width: 1.4),
                            ),
                            icon: const Icon(Icons.assignment_rounded),
                            label: const Text('Service steps'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _TrustChip(icon: Icons.format_list_numbered_rounded, label: 'Simple steps'),
                  _TrustChip(icon: Icons.folder_copy_outlined, label: 'Doc checklist'),
                  _TrustChip(icon: Icons.offline_pin_outlined, label: 'Works offline'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Choose a topic',
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Tap any card to view easy-to-read guides.',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: quickCategories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: 86,
            ),
            itemBuilder: (context, index) {
              final category = quickCategories[index];
              final hint = _categoryHints[category.id] ?? 'View guides';
              return Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => onExploreSchemes(categoryId: category.id),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: colors.primaryContainer,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(category.icon, size: 22, color: colors.primary),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                category.label,
                                style: textTheme.titleSmall,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                hint,
                                style: textTheme.bodySmall?.copyWith(fontSize: 12),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Featured scheme',
                style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
              TextButton.icon(
                onPressed: () => onExploreSchemes(),
                icon: const Text('See all'),
                label: const Icon(Icons.chevron_right_rounded, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 6),
          SchemeCard(
            scheme: featuredScheme,
            isSaved: bookmarks.isSchemeSaved(featuredScheme.id),
            onTap: () => Navigator.of(context).pushNamed(
              AppRoutes.schemeDetail,
              arguments: featuredScheme,
            ),
            onToggleSave: () => bookmarks.toggleScheme(featuredScheme.id),
          ),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Popular procedure',
                style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
              TextButton.icon(
                onPressed: onExploreServices,
                icon: const Text('See all'),
                label: const Icon(Icons.chevron_right_rounded, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ServiceCard(
            service: featuredService,
            isSaved: bookmarks.isServiceSaved(featuredService.id),
            onTap: () => Navigator.of(context).pushNamed(
              AppRoutes.serviceDetail,
              arguments: featuredService,
            ),
            onToggleSave: () => bookmarks.toggleService(featuredService.id),
          ),
        ],
      ),
    );
  }
}

class _TrustChip extends StatelessWidget {
  const _TrustChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 17, color: colors.primary),
        const SizedBox(width: 5),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: colors.onSurface),
        ),
      ],
    );
  }
}
