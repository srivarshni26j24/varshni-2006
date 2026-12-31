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
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    SeedCatalogService.categoryLabel(scheme.categoryId),
                    style: textTheme.labelSmall?.copyWith(color: Colors.white),
                  ),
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
                Text(
                  scheme.summary,
                  style: textTheme.bodyMedium?.copyWith(color: Colors.white.withValues(alpha: 0.92)),
                ),
                const SizedBox(height: 16),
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
                      label: '$totalSteps steps',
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
                      'Sample entry for preview — verify with official notices before applying.',
                      style: textTheme.bodySmall?.copyWith(color: colors.onPrimaryContainer),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 14),
          InfoSectionCard(
            title: 'Key benefit',
            icon: Icons.verified_rounded,
            child: Text(
              scheme.benefitHighlight,
              style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 14),
          InfoSectionCard(
            title: 'Who can apply',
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
                          Icon(Icons.check_circle_outline_rounded, size: 20, color: colors.primary),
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
          InfoSectionCard(
            title: 'Required documents',
            icon: Icons.folder_copy_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: scheme.requiredDocuments
                  .map(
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
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 14),
          InfoSectionCard(
            title: 'How to apply',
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
                      '$completedSteps of $totalSteps steps completed',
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
                const SizedBox(height: 14),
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
