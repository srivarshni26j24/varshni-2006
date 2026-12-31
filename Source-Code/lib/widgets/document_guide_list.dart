import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/bookmark_provider.dart';
import '../services/document_data_service.dart';
import '../theme/app_colors.dart';

/// Displays required documents with expandable plain-language explanations of
/// why each document is needed, where to obtain it, and how to prepare it,
/// plus an offline check-off readiness tracker.
class DocumentGuideList extends StatelessWidget {
  const DocumentGuideList({
    super.key,
    required this.parentId,
    required this.documentNames,
  });

  final String parentId;
  final List<String> documentNames;

  String get _trackerKey => 'doc:$parentId';

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final bookmarks = context.watch<BookmarkProvider>();

    final total = documentNames.length;
    final readyCount = bookmarks.completedStepCount(_trackerKey, total);
    final progress = total == 0 ? 0.0 : readyCount / total;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$readyCount of $total documents ready',
              style: textTheme.labelMedium?.copyWith(color: colors.primary),
            ),
            if (readyCount > 0)
              TextButton(
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                onPressed: () => bookmarks.clearStepsFor(_trackerKey),
                child: const Text('Reset'),
              )
            else
              Text(
                '${(progress * 100).round()}%',
                style: textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 7,
            backgroundColor: colors.surfaceContainerHighest,
            color: AppColors.successGreen,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Tap any document to see why it is needed, where to get it, and how to prepare it.',
          style: textTheme.bodySmall,
        ),
        const SizedBox(height: 12),
        ...List.generate(total, (index) {
          final info = DocumentDataService.describe(documentNames[index]);
          final isReady = bookmarks.isStepCompleted(_trackerKey, index);

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: isReady
                    ? AppColors.successGreen.withValues(alpha: 0.06)
                    : colors.surfaceContainerHighest.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isReady
                      ? AppColors.successGreen.withValues(alpha: 0.45)
                      : colors.outline.withValues(alpha: 0.6),
                ),
              ),
              child: ExpansionTile(
                initiallyExpanded: index == 0,
                shape: const Border(),
                collapsedShape: const Border(),
                tilePadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                leading: IconButton(
                  tooltip: isReady ? 'Mark document pending' : 'Mark document ready',
                  onPressed: () => bookmarks.toggleStep(_trackerKey, index),
                  icon: Icon(
                    isReady ? Icons.check_circle_rounded : Icons.circle_outlined,
                    color: isReady ? AppColors.successGreen : colors.primary,
                  ),
                ),
                title: Text(
                  info.name,
                  style: textTheme.titleSmall?.copyWith(
                    decoration: isReady ? TextDecoration.lineThrough : null,
                    color: isReady ? colors.onSurfaceVariant : colors.onSurface,
                  ),
                ),
                children: [
                  _DocDetailRow(
                    icon: Icons.help_outline_rounded,
                    label: 'Why it is needed',
                    text: info.whyNeeded,
                  ),
                  const SizedBox(height: 8),
                  _DocDetailRow(
                    icon: Icons.location_city_outlined,
                    label: 'Where to obtain it',
                    text: info.whereToGet,
                  ),
                  const SizedBox(height: 8),
                  _DocDetailRow(
                    icon: Icons.fact_check_outlined,
                    label: 'How to prepare',
                    text: info.howToPrepare,
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _DocDetailRow extends StatelessWidget {
  const _DocDetailRow({
    required this.icon,
    required this.label,
    required this.text,
  });

  final IconData icon;
  final String label;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 17, color: colors.primary),
        const SizedBox(width: 8),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: textTheme.bodySmall?.copyWith(color: colors.onSurface),
              children: [
                TextSpan(
                  text: '$label: ',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: colors.primary,
                  ),
                ),
                TextSpan(text: text),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
