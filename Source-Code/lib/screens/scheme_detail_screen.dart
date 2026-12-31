import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/scheme_model.dart';
import '../providers/bookmark_provider.dart';
import '../services/seed_catalog_service.dart';
import '../widgets/info_section_card.dart';
import '../widgets/step_tile.dart';

class SchemeDetailScreen extends StatelessWidget {
  const SchemeDetailScreen({super.key, required this.scheme});

  final GovernmentScheme scheme;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final bookmarks = context.watch<BookmarkProvider>();
    final isSaved = bookmarks.isSchemeSaved(scheme.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scheme Details'),
        actions: [
          IconButton(
            tooltip: isSaved ? 'Remove bookmark' : 'Save scheme',
            onPressed: () => bookmarks.toggleScheme(scheme.id),
            icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          if (scheme.isSampleData)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: colors.secondaryContainer.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, size: 18, color: colors.onSecondaryContainer),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Sample Phase 1 entry — replace with verified official data.',
                      style: textTheme.labelMedium?.copyWith(color: colors.onSecondaryContainer),
                    ),
                  ),
                ],
              ),
            ),
          Text(
            SeedCatalogService.categoryLabel(scheme.categoryId),
            style: textTheme.labelLarge?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            scheme.title,
            style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            scheme.department,
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          Text(scheme.summary, style: textTheme.bodyLarge),
          const SizedBox(height: 16),
          InfoSectionCard(
            title: 'Benefit & timeline',
            icon: Icons.verified_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  scheme.benefitHighlight,
                  style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                Text(
                  'Estimated processing: ${scheme.estimatedTimeline}',
                  style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          InfoSectionCard(
            title: 'Eligibility',
            icon: Icons.checklist_rounded,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: scheme.eligibility
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.circle, size: 7, color: colors.primary),
                          const SizedBox(width: 10),
                          Expanded(child: Text(item, style: textTheme.bodyMedium)),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 12),
          InfoSectionCard(
            title: 'Required documents',
            icon: Icons.description_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: scheme.requiredDocuments
                  .map(
                    (doc) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.insert_drive_file_outlined, size: 18, color: colors.secondary),
                          const SizedBox(width: 10),
                          Expanded(child: Text(doc, style: textTheme.bodyMedium)),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 12),
          InfoSectionCard(
            title: 'How to apply (tap to check off)',
            icon: Icons.route_outlined,
            child: Column(
              children: List.generate(
                scheme.applicationSteps.length,
                (index) => StepTile(
                  stepNumber: index + 1,
                  description: scheme.applicationSteps[index],
                  completed: bookmarks.isStepCompleted(scheme.id, index),
                  onToggle: () => bookmarks.toggleStep(scheme.id, index),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
