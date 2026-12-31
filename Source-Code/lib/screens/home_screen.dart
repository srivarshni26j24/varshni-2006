import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../models/recent_item.dart';
import '../providers/app_settings_provider.dart';
import '../providers/bookmark_provider.dart';
import '../providers/recently_viewed_provider.dart';
import '../routes/app_routes.dart';
import '../services/app_localizations.dart';
import '../services/seed_catalog_service.dart';
import '../theme/app_colors.dart';
import '../widgets/benivo_logo.dart';
import '../widgets/category_card.dart';
import '../widgets/language_toggle_pill.dart';

class _PopularTopic {
  const _PopularTopic({
    required this.label,
    required this.icon,
    required this.itemId,
    required this.isScheme,
  });

  final String label;
  final IconData icon;
  final String itemId;
  final bool isScheme;
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onExploreSchemes,
    required this.onExploreServices,
    required this.onOpenQuiz,
    required this.onOpenSearch,
    required this.onOpenSaved,
    required this.onOpenReference,
  });

  final void Function({String? categoryId}) onExploreSchemes;
  final VoidCallback onExploreServices;
  final VoidCallback onOpenQuiz;
  final VoidCallback onOpenSearch;
  final VoidCallback onOpenSaved;
  final VoidCallback onOpenReference;

  static const List<_PopularTopic> _popularTopics = [
    _PopularTopic(
      label: 'Merit Scholarship',
      icon: Icons.school_outlined,
      itemId: 'scheme-edu-scholarship',
      isScheme: true,
    ),
    _PopularTopic(
      label: 'Farmer Support',
      icon: Icons.agriculture_outlined,
      itemId: 'scheme-agri-income',
      isScheme: true,
    ),
    _PopularTopic(
      label: 'Health Card',
      icon: Icons.health_and_safety_outlined,
      itemId: 'scheme-health-cover',
      isScheme: true,
    ),
    _PopularTopic(
      label: 'Address Update',
      icon: Icons.home_outlined,
      itemId: 'service-address-update',
      isScheme: false,
    ),
    _PopularTopic(
      label: 'Income Certificate',
      icon: Icons.receipt_long_outlined,
      itemId: 'service-income-cert',
      isScheme: false,
    ),
    _PopularTopic(
      label: 'Senior Pension',
      icon: Icons.account_balance_wallet_outlined,
      itemId: 'scheme-fin-pension',
      isScheme: true,
    ),
  ];

  void _openPopularTopic(BuildContext context, _PopularTopic topic) {
    if (topic.isScheme) {
      final scheme = SeedCatalogService.schemeById(topic.itemId);
      if (scheme != null) {
        Navigator.of(context).pushNamed(AppRoutes.schemeDetail, arguments: scheme);
      }
    } else {
      final service = SeedCatalogService.serviceById(topic.itemId);
      if (service != null) {
        Navigator.of(context).pushNamed(AppRoutes.serviceDetail, arguments: service);
      }
    }
  }

  void _openRecentItem(BuildContext context, RecentItem item) {
    if (item.type == RecentItemType.scheme) {
      final scheme = SeedCatalogService.schemeById(item.id);
      if (scheme != null) {
        Navigator.of(context).pushNamed(AppRoutes.schemeDetail, arguments: scheme);
      }
    } else {
      final service = SeedCatalogService.serviceById(item.id);
      if (service != null) {
        Navigator.of(context).pushNamed(AppRoutes.serviceDetail, arguments: service);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isGuest = context.watch<AppSettingsProvider>().isGuestMode;
    final bookmarks = context.watch<BookmarkProvider>();
    final recentProvider = context.watch<RecentlyViewedProvider>();
    final recentItems = recentProvider.items;
    final l10n = context.l10n;

    final quickCategories = SeedCatalogService.schemeCategories;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
        children: [
          // Brand header with saved & settings shortcuts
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
                      l10n.appTagline,
                      style: textTheme.bodySmall,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const LanguageTogglePill(),
              const SizedBox(width: 6),
              IconButton(
                tooltip: l10n.savedItems,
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
                tooltip: l10n.settings,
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

          // 1. Welcome Message Banner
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
                        color: AppColors.primaryBlue.withValues(alpha: 0.2),
                        blurRadius: 16,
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
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          isGuest ? l10n.exploringAsGuestBadge : l10n.welcomeBackBadge,
                          style: textTheme.labelSmall?.copyWith(
                            color: Colors.white,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        isGuest ? l10n.welcomeGuestBang : l10n.welcomeToBenivoBang,
                        style: textTheme.headlineSmall?.copyWith(color: Colors.white),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l10n.homeBannerSubtitle,
                        style: textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // 2. Search Bar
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
                        l10n.homeSearchHint,
                        style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 22),

          // 3. Government Scheme Categories
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.schemeCategories,
                style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
              TextButton.icon(
                onPressed: () => Navigator.of(context).pushNamed(AppRoutes.categories),
                icon: Text(l10n.seeAll),
                label: const Icon(Icons.chevron_right_rounded, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...quickCategories.map(
            (category) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: CategoryCard(
                category: category,
                schemeCount: SeedCatalogService.schemesInCategory(category.id).length,
                onTap: () => Navigator.of(context).pushNamed(
                  AppRoutes.categorySchemes,
                  arguments: category,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // 4. Popular Topics
          Text(
            l10n.popularTopics,
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.popularTopicsSub,
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _popularTopics.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final topic = _popularTopics[index];
                return ActionChip(
                  avatar: Icon(topic.icon, size: 18, color: colors.primary),
                  label: Text(topic.label),
                  onPressed: () => _openPopularTopic(context, topic),
                );
              },
            ),
          ),
          const SizedBox(height: 24),

          // 5. Recently Viewed Information
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.recentlyViewed,
                style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
              if (recentItems.isNotEmpty)
                TextButton(
                  onPressed: recentProvider.clear,
                  child: Text(l10n.clear),
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (recentItems.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: colors.primaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.history_rounded, color: colors.primary),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l10n.nothingViewedYet, style: textTheme.titleSmall),
                          const SizedBox(height: 2),
                          Text(
                            l10n.nothingViewedDesc,
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ...recentItems.take(3).map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: ListTile(
                        leading: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: colors.primaryContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            item.type == RecentItemType.scheme
                                ? Icons.account_balance_outlined
                                : Icons.assignment_outlined,
                            color: colors.primary,
                            size: 21,
                          ),
                        ),
                        title: Text(
                          item.title,
                          style: textTheme.titleSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          '${item.type == RecentItemType.scheme ? 'Scheme' : 'Procedure'} • ${item.subtitle}',
                          style: textTheme.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: Icon(Icons.chevron_right_rounded, color: colors.primary),
                        onTap: () => _openRecentItem(context, item),
                      ),
                    ),
                  ),
                ),
          const SizedBox(height: 24),

          // 6. Quick Reference Section
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.school_outlined, color: colors.primary),
              ),
              title: Text(l10n.learningHubTitle, style: textTheme.titleSmall),
              subtitle: Text(l10n.learningHubSub),
              trailing: Icon(Icons.arrow_forward_rounded, color: colors.primary),
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.learning),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.route_rounded, color: colors.primary),
              ),
              title: Text(l10n.stepGuidanceTitle, style: textTheme.titleSmall),
              subtitle: Text(l10n.stepGuidanceSub),
              trailing: Icon(Icons.arrow_forward_rounded, color: colors.primary),
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.guidance),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.lightbulb_outline_rounded, color: colors.primary),
              ),
              title: Text(l10n.practicalExamplesTitle, style: textTheme.titleSmall),
              subtitle: Text(l10n.practicalExamplesSub),
              trailing: Icon(Icons.arrow_forward_rounded, color: colors.primary),
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.examples),
            ),
          ),
          const SizedBox(height: 20),

          Text(
            l10n.quickReference,
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.quickReferenceSub,
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            mainAxisExtent: 124,
            children: [
              _QuickReferenceTile(
                icon: Icons.bookmarks_outlined,
                title: l10n.savedGuides,
                subtitle: l10n.isTamil
                    ? '${bookmarks.totalSavedCount} ஆஃப்லைன்'
                    : '${bookmarks.totalSavedCount} offline',
                onTap: onOpenSaved,
              ),
              _QuickReferenceTile(
                icon: Icons.help_outline_rounded,
                title: l10n.faqsAnswers,
                subtitle: l10n.byTopic,
                onTap: () => Navigator.of(context).pushNamed(AppRoutes.faq),
              ),
              _QuickReferenceTile(
                icon: Icons.checklist_rounded,
                title: l10n.eligibilityGuide,
                subtitle: l10n.whoMayQualify,
                onTap: () => Navigator.of(context).pushNamed(AppRoutes.eligibility),
              ),
              _QuickReferenceTile(
                icon: Icons.quiz_outlined,
                title: l10n.quickQuiz,
                subtitle: l10n.testKnowledge,
                onTap: onOpenQuiz,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickReferenceTile extends StatelessWidget {
  const _QuickReferenceTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 20, color: colors.primary),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: textTheme.titleSmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                subtitle,
                style: textTheme.bodySmall?.copyWith(fontSize: 12),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
