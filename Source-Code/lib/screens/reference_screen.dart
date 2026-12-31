import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../models/scheme_model.dart';
import '../providers/bookmark_provider.dart';
import '../routes/app_routes.dart';
import '../services/app_localizations.dart';
import '../services/seed_catalog_service.dart';
import '../theme/app_colors.dart';
import '../utils/validators.dart';
import '../widgets/category_chip_bar.dart';
import '../widgets/empty_state_view.dart';

class ReferenceScreen extends StatefulWidget {
  const ReferenceScreen({super.key});

  @override
  State<ReferenceScreen> createState() => _ReferenceScreenState();
}

class _ReferenceScreenState extends State<ReferenceScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategoryId = AppConstants.categoryAll;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _copyLink(String url) async {
    await Clipboard.setData(ClipboardData(text: url));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Copied official link: $url'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bookmarks = context.watch<BookmarkProvider>();
    final l10n = context.l10n;

    final normalized = Validators.normalizeQuery(_query);
    final baseSchemes = SeedCatalogService.schemesInCategory(_selectedCategoryId);
    final schemes = normalized.isEmpty
        ? baseSchemes
        : baseSchemes.where((s) {
            final haystack = [
              s.title,
              s.department,
              s.summary,
              s.benefitHighlight,
              s.shortEligibility,
              ...s.requiredDocuments,
            ].join(' ').toLowerCase();
            return haystack.contains(normalized);
          }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.titleQuickReference),
        actions: [
          IconButton(
            tooltip: l10n.savedItems,
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.savedItems),
            icon: Badge.count(
              count: bookmarks.totalSavedCount,
              isLabelVisible: bookmarks.totalSavedCount > 0,
              child: const Icon(Icons.bookmarks_outlined),
            ),
          ),
          IconButton(
            tooltip: l10n.settings,
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.settings),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          // Blue Quick Reference Header
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? const [Color(0xFF163D6E), Color(0xFF0E2A4D)]
                    : const [AppColors.primaryBlue, AppColors.accentSky],
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.fact_check_rounded, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'At-a-Glance Scheme Reference',
                        style: textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Summaries, eligibility, documents, application steps, and official links in concise cards.',
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Quick tools strip
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _ShortcutChip(
                  icon: Icons.help_outline_rounded,
                  label: 'All FAQs',
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.faq),
                ),
                const SizedBox(width: 8),
                _ShortcutChip(
                  icon: Icons.school_outlined,
                  label: 'Learning Hub',
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.learning),
                ),
                const SizedBox(width: 8),
                _ShortcutChip(
                  icon: Icons.route_rounded,
                  label: 'Step Guide',
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.guidance),
                ),
                const SizedBox(width: 8),
                _ShortcutChip(
                  icon: Icons.language_rounded,
                  label: 'Apply Portals',
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.applicationGuidance),
                ),
                const SizedBox(width: 8),
                _ShortcutChip(
                  icon: Icons.bookmarks_outlined,
                  label: 'Saved (${bookmarks.totalSavedCount})',
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.savedItems),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Search box for quick reference
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Filter quick reference cards...',
              prefixIcon: Icon(Icons.search_rounded, color: colors.primary),
              suffixIcon: _query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                      icon: const Icon(Icons.close_rounded),
                    ),
            ),
          ),
          const SizedBox(height: 10),

          // Category chips (uses internal horizontal padding; align cleanly)
          Transform.translate(
            offset: const Offset(-16, 0),
            child: SizedBox(
              width: MediaQuery.of(context).size.width,
              child: CategoryChipBar(
                categories: SeedCatalogService.categories,
                selectedId: _selectedCategoryId,
                onSelected: (id) => setState(() => _selectedCategoryId = id),
              ),
            ),
          ),
          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Scheme reference cards (${schemes.length})',
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              if (_selectedCategoryId != AppConstants.categoryAll || _query.isNotEmpty)
                TextButton(
                  onPressed: () => setState(() {
                    _selectedCategoryId = AppConstants.categoryAll;
                    _searchController.clear();
                    _query = '';
                  }),
                  child: const Text('Reset'),
                ),
            ],
          ),
          const SizedBox(height: 8),

          if (schemes.isEmpty)
            EmptyStateView(
              icon: Icons.search_off_rounded,
              title: 'No matching reference cards',
              subtitle: 'Try another keyword or switch back to All categories.',
              actionLabel: 'Reset filters',
              onAction: () => setState(() {
                _selectedCategoryId = AppConstants.categoryAll;
                _searchController.clear();
                _query = '';
              }),
            )
          else
            ...schemes.map(
              (scheme) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _QuickReferenceSchemeCard(
                  scheme: scheme,
                  isSaved: bookmarks.isSchemeSaved(scheme.id),
                  onToggleSave: () => bookmarks.toggleScheme(scheme.id),
                  onCopyLink: _copyLink,
                  onOpenDetails: () => Navigator.of(context).pushNamed(
                    AppRoutes.schemeDetail,
                    arguments: scheme,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ShortcutChip extends StatelessWidget {
  const _ShortcutChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ActionChip(
      avatar: Icon(icon, size: 17, color: colors.primary),
      label: Text(label),
      onPressed: onTap,
    );
  }
}

class _QuickReferenceSchemeCard extends StatelessWidget {
  const _QuickReferenceSchemeCard({
    required this.scheme,
    required this.isSaved,
    required this.onToggleSave,
    required this.onCopyLink,
    required this.onOpenDetails,
  });

  final GovernmentScheme scheme;
  final bool isSaved;
  final VoidCallback onToggleSave;
  final ValueChanged<String> onCopyLink;
  final VoidCallback onOpenDetails;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final links = scheme.resolvedOfficialLinks;
    final primaryUrl = links.isNotEmpty ? links.first.url : scheme.officialPortal;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title + Category badge
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                        decoration: BoxDecoration(
                          color: colors.primaryContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          SeedCatalogService.categoryLabel(scheme.categoryId),
                          style: textTheme.labelSmall?.copyWith(
                            color: colors.primary,
                            fontSize: 11,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        scheme.title,
                        style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 2),
                      Text(scheme.department, style: textTheme.bodySmall),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: isSaved ? 'Remove bookmark' : 'Save scheme',
                  onPressed: onToggleSave,
                  icon: Icon(
                    isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                    color: isSaved ? colors.primary : colors.onSurfaceVariant,
                  ),
                ),
                TextButton(
                  onPressed: onOpenDetails,
                  child: const Text('Full guide'),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // 1. Scheme Summary
            _CompactInfoBlock(
              icon: Icons.summarize_outlined,
              label: 'Scheme summary',
              child: Text(
                '${scheme.summary} (${scheme.benefitHighlight})',
                style: textTheme.bodySmall?.copyWith(color: colors.onSurface),
              ),
            ),
            const SizedBox(height: 8),

            // 2. Eligibility Conditions
            _CompactInfoBlock(
              icon: Icons.checklist_rounded,
              label: 'Eligibility conditions',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: scheme.eligibility
                    .map(
                      (rule) => Padding(
                        padding: const EdgeInsets.only(bottom: 3),
                        child: Text(
                          '• $rule',
                          style: textTheme.bodySmall?.copyWith(color: colors.onSurface),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 8),

            // 3. Required Documents
            _CompactInfoBlock(
              icon: Icons.folder_copy_outlined,
              label: 'Required documents',
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: scheme.requiredDocuments
                    .map(
                      (doc) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: colors.surface,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: colors.outline.withValues(alpha: 0.6)),
                        ),
                        child: Text(
                          doc,
                          style: textTheme.labelSmall?.copyWith(
                            color: colors.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 8),

            // 4. Application Steps
            _CompactInfoBlock(
              icon: Icons.format_list_numbered_rounded,
              label: 'Application steps',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(
                  scheme.applicationSteps.length,
                  (i) => Padding(
                    padding: const EdgeInsets.only(bottom: 3),
                    child: Text(
                      '${i + 1}. ${scheme.applicationSteps[i]}',
                      style: textTheme.bodySmall?.copyWith(color: colors.onSurface),
                    ),
                  ),
                ),
              ),
            ),

            // 5. Official Website Link
            if (primaryUrl.isNotEmpty) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: colors.primaryContainer.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.public_rounded, size: 18, color: colors.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Official website',
                            style: textTheme.labelSmall?.copyWith(
                              color: colors.primary,
                              fontSize: 10,
                            ),
                          ),
                          Text(
                            primaryUrl,
                            style: textTheme.bodySmall?.copyWith(
                              color: colors.onPrimaryContainer,
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Copy official link',
                      onPressed: () => onCopyLink(primaryUrl),
                      icon: Icon(Icons.copy_rounded, size: 18, color: colors.primary),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CompactInfoBlock extends StatelessWidget {
  const _CompactInfoBlock({
    required this.icon,
    required this.label,
    required this.child,
  });

  final IconData icon;
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: colors.primary),
              const SizedBox(width: 6),
              Text(
                label,
                style: textTheme.labelSmall?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          child,
        ],
      ),
    );
  }
}
