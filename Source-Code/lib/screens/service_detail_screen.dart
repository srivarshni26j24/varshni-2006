import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/service_procedure_model.dart';
import '../providers/bookmark_provider.dart';
import '../providers/recently_viewed_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/info_section_card.dart';
import '../widgets/step_tile.dart';

class ServiceDetailScreen extends StatefulWidget {
  const ServiceDetailScreen({super.key, required this.service});

  final ServiceProcedure service;

  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<RecentlyViewedProvider>().recordService(widget.service);
    });
  }

  @override
  Widget build(BuildContext context) {
    final service = widget.service;
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bookmarks = context.watch<BookmarkProvider>();
    final isSaved = bookmarks.isServiceSaved(service.id);
    final totalSteps = service.steps.length;
    final completedSteps = bookmarks.completedStepCount(service.id, totalSteps);
    final progress = totalSteps == 0 ? 0.0 : completedSteps / totalSteps;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Procedure Guide'),
        actions: [
          IconButton(
            tooltip: isSaved ? 'Remove bookmark' : 'Save service',
            onPressed: () => bookmarks.toggleService(service.id),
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
                    : const [AppColors.accentSky, AppColors.primaryBlueDark],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _HeaderBadge(icon: Icons.layers_outlined, label: service.mode.label),
                    _HeaderBadge(icon: Icons.schedule_rounded, label: service.estimatedTime),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  service.title,
                  style: textTheme.headlineSmall?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 6),
                Text(
                  service.agency,
                  style: textTheme.bodyMedium?.copyWith(color: Colors.white.withValues(alpha: 0.85)),
                ),
                const SizedBox(height: 14),
                Text(
                  service.summary,
                  style: textTheme.bodyMedium?.copyWith(color: Colors.white.withValues(alpha: 0.92)),
                ),
              ],
            ),
          ),
          if (service.isSampleData) ...[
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
                      'Sample procedure guide — confirm current fees and steps at the official office.',
                      style: textTheme.bodySmall?.copyWith(color: colors.onPrimaryContainer),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 14),
          InfoSectionCard(
            title: 'Fees & office notes',
            icon: Icons.payments_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.feeSummary,
                  style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                ),
                if (service.officeNote.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    service.officeNote,
                    style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
          InfoSectionCard(
            title: 'Documents checklist',
            icon: Icons.folder_copy_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: service.requiredDocuments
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
            title: 'Step-by-step instructions',
            icon: Icons.format_list_numbered_rounded,
            trailing: completedSteps > 0
                ? TextButton(
                    onPressed: () => bookmarks.clearStepsFor(service.id),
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
                    description: service.steps[index],
                    completed: bookmarks.isStepCompleted(service.id, index),
                    onToggle: () => bookmarks.toggleStep(service.id, index),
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

class _HeaderBadge extends StatelessWidget {
  const _HeaderBadge({required this.icon, required this.label});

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
