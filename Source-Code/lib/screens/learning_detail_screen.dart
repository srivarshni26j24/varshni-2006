import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/learning_module.dart';
import '../providers/bookmark_provider.dart';
import '../services/learning_data_service.dart';
import '../theme/app_colors.dart';
import '../widgets/info_section_card.dart';

class LearningDetailScreen extends StatelessWidget {
  const LearningDetailScreen({
    super.key,
    required this.topic,
    required this.topicIndex,
  });

  final LearningTopic topic;
  final int topicIndex;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bookmarks = context.watch<BookmarkProvider>();
    final isDone = bookmarks.isStepCompleted(LearningDataService.trackerKey, topicIndex);
    final isSaved = bookmarks.isLearningSaved(topic.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(topic.badge),
        actions: [
          IconButton(
            tooltip: isSaved ? 'Remove guide bookmark' : 'Save learning guide',
            onPressed: () => bookmarks.toggleLearning(topic.id),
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
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(topic.icon, color: Colors.white, size: 26),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        topic.readTime,
                        style: textTheme.labelSmall?.copyWith(color: Colors.white),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  topic.title,
                  style: textTheme.headlineSmall?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 6),
                Text(
                  topic.subtitle,
                  style: textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // 1. Topic Explanation
          InfoSectionCard(
            title: 'Topic explanation',
            icon: Icons.menu_book_rounded,
            child: Text(topic.explanation, style: textTheme.bodyLarge),
          ),
          const SizedBox(height: 14),

          // 2. Simple Example
          InfoSectionCard(
            title: 'Practical example',
            icon: Icons.lightbulb_outline_rounded,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: colors.primaryContainer.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    topic.exampleTitle,
                    style: textTheme.titleSmall?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    topic.exampleBody,
                    style: textTheme.bodyMedium?.copyWith(color: colors.onPrimaryContainer),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // 3. Important Points
          InfoSectionCard(
            title: 'Important points to remember',
            icon: Icons.star_outline_rounded,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: topic.importantPoints
                  .map(
                    (point) => Padding(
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
                          Expanded(child: Text(point, style: textTheme.bodyMedium)),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 14),

          // 4. Easy-to-Read Reference Material
          InfoSectionCard(
            title: 'Quick reference material',
            icon: Icons.bookmark_added_outlined,
            child: Column(
              children: topic.referenceMaterials
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: colors.surfaceContainerHighest.withValues(alpha: 0.45),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: colors.outline.withValues(alpha: 0.55)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.term,
                              style: textTheme.titleSmall?.copyWith(
                                color: colors.primary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(item.summary, style: textTheme.bodySmall?.copyWith(color: colors.onSurface)),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 18),

          // Mark lesson complete button
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => bookmarks.toggleStep(LearningDataService.trackerKey, topicIndex),
              style: FilledButton.styleFrom(
                backgroundColor: isDone ? AppColors.successGreen : colors.primary,
                foregroundColor: Colors.white,
              ),
              icon: Icon(isDone ? Icons.check_circle_rounded : Icons.check_rounded),
              label: Text(isDone ? 'Topic Completed (Tap to Undo)' : 'Mark Topic as Completed'),
            ),
          ),
        ],
      ),
    );
  }
}
