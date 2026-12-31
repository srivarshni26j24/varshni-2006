import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/service_procedure_model.dart';
import '../providers/bookmark_provider.dart';
import '../widgets/info_section_card.dart';
import '../widgets/step_tile.dart';

class ServiceDetailScreen extends StatelessWidget {
  const ServiceDetailScreen({super.key, required this.service});

  final ServiceProcedure service;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final bookmarks = context.watch<BookmarkProvider>();
    final isSaved = bookmarks.isServiceSaved(service.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Procedure Guide'),
        actions: [
          IconButton(
            tooltip: isSaved ? 'Remove bookmark' : 'Save service',
            onPressed: () => bookmarks.toggleService(service.id),
            icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          if (service.isSampleData)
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
                      'Sample Phase 1 procedure — replace with verified agency steps.',
                      style: textTheme.labelMedium?.copyWith(color: colors.onSecondaryContainer),
                    ),
                  ),
                ],
              ),
            ),
          Wrap(
            spacing: 8,
            children: [
              Chip(label: Text(service.mode.label)),
              Chip(label: Text(service.estimatedTime)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            service.title,
            style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            service.agency,
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          Text(service.summary, style: textTheme.bodyLarge),
          const SizedBox(height: 16),
          InfoSectionCard(
            title: 'Fees & notes',
            icon: Icons.payments_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.feeSummary,
                  style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
                if (service.officeNote.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    service.officeNote,
                    style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          InfoSectionCard(
            title: 'Documents checklist',
            icon: Icons.description_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: service.requiredDocuments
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
            title: 'Procedure steps (tap to check off)',
            icon: Icons.format_list_numbered_rounded,
            child: Column(
              children: List.generate(
                service.steps.length,
                (index) => StepTile(
                  stepNumber: index + 1,
                  description: service.steps[index],
                  completed: bookmarks.isStepCompleted(service.id, index),
                  onToggle: () => bookmarks.toggleStep(service.id, index),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
