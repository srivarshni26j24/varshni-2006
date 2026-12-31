import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/scheme_model.dart';
import '../providers/bookmark_provider.dart';
import '../providers/recently_viewed_provider.dart';
import '../services/seed_catalog_service.dart';
import '../theme/app_colors.dart';
import '../widgets/info_section_card.dart';
import '../widgets/step_tile.dart';

class SchemeDetailScreen extends StatefulWidget {
  const SchemeDetailScreen({super.key, required this.scheme});

  final GovernmentScheme scheme;

  @override
  State<SchemeDetailScreen> createState() => _SchemeDetailScreenState();
}

class _SchemeDetailScreenState extends State<SchemeDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<RecentlyViewedProvider>().recordScheme(widget.scheme);
    });
  }

  Future<void> _copyLink(String url) async {
    await Clipboard.setData(ClipboardData(text: url));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Copied link: $url'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = widget.scheme;
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bookmarks = context.watch<BookmarkProvider>();
    final isSaved = bookmarks.isSchemeSaved(scheme.id);
    final totalSteps = scheme.applicationSteps.length;
    final completedSteps = bookmarks.completedStepCount(scheme.id, totalSteps);
    final progress = totalSteps == 0 ? 0.0 : completedSteps / totalSteps;
    final links = scheme.resolvedOfficialLinks;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scheme Details'),
        actions: [
          IconButton(
            tooltip: isSaved ? 'Remove bookmark' : 'Save scheme',
            onPressed: () => bookmarks.toggleScheme(scheme.id),
            icon: Icon(
              isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
              color: isSaved ? colors.primary : null,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          // Header banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? const [Color(0xFF163D6E), Color(0xFF0E2A4D)]
                    : const [AppColors.primaryBlue, AppColors.primaryBlueDark],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        SeedCatalogService.categoryLabel(scheme.categoryId),
                        style: textTheme.labelSmall?.copyWith(color: Colors.white),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        scheme.applicationMode,
                        style: textTheme.labelSmall?.copyWith(color: Colors.white),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  scheme.title,
                  style: textTheme.headlineSmall?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 6),
                Text(
                  scheme.department,
                  style: textTheme.bodyMedium?.copyWith(color: Colors.white.withValues(alpha: 0.85)),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _HeaderFactBadge(
                      icon: Icons.schedule_rounded,
                      label: scheme.estimatedTimeline,
                    ),
                    _HeaderFactBadge(
                      icon: Icons.format_list_numbered_rounded,
                      label: '$totalSteps simple steps',
                    ),
                  ],
                ),
              ],
            ),
          ),

          if (scheme.isSampleData) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: colors.primaryContainer.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline_rounded, size: 18, color: colors.primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Sample guide written in plain language — confirm latest dates and rules on official notices.',
                      style: textTheme.bodySmall?.copyWith(color: colors.onPrimaryContainer),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 14),

          // 1. Scheme Overview
          InfoSectionCard(
            title: 'Scheme overview',
            icon: Icons.menu_book_rounded,
            child: Text(
              scheme.resolvedOverview,
              style: textTheme.bodyLarge,
            ),
          ),
          const SizedBox(height: 14),

          // 2. Purpose
          InfoSectionCard(
            title: 'Purpose',
            icon: Icons.flag_outlined,
            child: Text(
              scheme.resolvedPurpose,
              style: textTheme.bodyLarge,
            ),
          ),
          const SizedBox(height: 14),

          // 3. Benefits
          InfoSectionCard(
            title: 'Benefits',
            icon: Icons.verified_rounded,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: scheme.resolvedBenefits
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.check_circle_rounded,
                            size: 20,
                            color: AppColors.successGreen,
                          ),
                          const SizedBox(width: 10),
                          Expanded(child: Text(item, style: textTheme.bodyMedium)),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 14),

          // 4. Eligibility
          InfoSectionCard(
            title: 'Eligibility',
            icon: Icons.checklist_rounded,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: scheme.eligibility
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.person_outline_rounded, size: 20, color: colors.primary),
                          const SizedBox(width: 10),
                          Expanded(child: Text(item, style: textTheme.bodyMedium)),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 14),

          // 5. Required documents
          InfoSectionCard(
            title: 'Required documents',
            icon: Icons.folder_copy_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Keep clear copies ready and make sure your name matches on every document.',
                  style: textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                ...scheme.requiredDocuments.map(
                  (doc) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.description_outlined, size: 20, color: colors.primary),
                        const SizedBox(width: 10),
                        Expanded(child: Text(doc, style: textTheme.bodyMedium)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // 6. Application process (interactive step tracker)
          InfoSectionCard(
            title: 'Application process',
            icon: Icons.route_rounded,
            trailing: completedSteps > 0
                ? TextButton(
                    onPressed: () => bookmarks.clearStepsFor(scheme.id),
                    child: const Text('Reset'),
                  )
                : null,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$completedSteps of $totalSteps steps done',
                      style: textTheme.labelMedium?.copyWith(color: colors.primary),
                    ),
                    Text(
                      '${(progress * 100).round()}%',
                      style: textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: colors.surfaceContainerHighest,
                    color: AppColors.successGreen,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Tap each step to mark it complete as you prepare.',
                  style: textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                ...List.generate(
                  totalSteps,
                  (index) => StepTile(
                    stepNumber: index + 1,
                    description: scheme.applicationSteps[index],
                    completed: bookmarks.isStepCompleted(scheme.id, index),
                    onToggle: () => bookmarks.toggleStep(scheme.id, index),
                  ),
                ),
              ],
            ),
          ),

          // 7. Official reference links
          if (links.isNotEmpty) ...[
            const SizedBox(height: 14),
            InfoSectionCard(
              title: 'Official reference links',
              icon: Icons.link_rounded,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Always confirm rules and submit forms only through official websites.',
                    style: textTheme.bodySmall,
                  ),
                  const SizedBox(height: 12),
                  ...links.map(
                    (link) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: colors.surfaceContainerHighest.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: colors.outline.withValues(alpha: 0.6)),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: colors.primaryContainer,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(Icons.public_rounded, size: 18, color: colors.primary),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(link.label, style: textTheme.titleSmall),
                                  const SizedBox(height: 2),
                                  Text(
                                    link.url,
                                    style: textTheme.bodySmall?.copyWith(color: colors.primary),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  if (link.note != null && link.note!.isNotEmpty) ...[
                                    const SizedBox(height: 2),
                                    Text(link.note!, style: textTheme.bodySmall),
                                  ],
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Copy link',
                              onPressed: () => _copyLink(link.url),
                              icon: Icon(Icons.copy_rounded, size: 20, color: colors.primary),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _HeaderFactBadge extends StatelessWidget {
  const _HeaderFactBadge({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
