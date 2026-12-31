import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/guidance_step.dart';
import '../models/service_procedure_model.dart';
import '../providers/bookmark_provider.dart';
import '../routes/app_routes.dart';
import '../services/app_localizations.dart';
import '../services/guidance_data_service.dart';
import '../services/seed_catalog_service.dart';
import '../theme/app_colors.dart';
import '../widgets/step_tile.dart';

class StepGuidanceScreen extends StatefulWidget {
  const StepGuidanceScreen({super.key, this.initialServiceId});

  final String? initialServiceId;

  @override
  State<StepGuidanceScreen> createState() => _StepGuidanceScreenState();
}

class _StepGuidanceScreenState extends State<StepGuidanceScreen> {
  String _selectedGuideId = GuidanceDataService.generalJourneyId;

  @override
  void initState() {
    super.initState();
    if (widget.initialServiceId != null) {
      _selectedGuideId = widget.initialServiceId!;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bookmarks = context.watch<BookmarkProvider>();
    final l10n = context.l10n;

    final isGeneral = _selectedGuideId == GuidanceDataService.generalJourneyId;
    final selectedService = isGeneral
        ? null
        : SeedCatalogService.serviceById(_selectedGuideId);

    final totalSteps = isGeneral
        ? GuidanceDataService.stages.length
        : (selectedService?.steps.length ?? 0);
    final completedSteps = bookmarks.completedStepCount(_selectedGuideId, totalSteps);
    final progress = totalSteps == 0 ? 0.0 : completedSteps / totalSteps;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.titleStepGuide),
        actions: [
          if (completedSteps > 0)
            TextButton(
              onPressed: () => bookmarks.clearStepsFor(_selectedGuideId),
              child: Text(l10n.reset),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 6, 16, 32),
        children: [
          // Top progress summary card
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
                      child: const Icon(Icons.route_rounded, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isGeneral
                                ? 'Complete Application Journey'
                                : (selectedService?.title ?? 'Procedure Guide'),
                            style: textTheme.titleLarge?.copyWith(color: Colors.white),
                          ),
                          Text(
                            '$completedSteps of $totalSteps steps completed',
                            style: textTheme.bodySmall?.copyWith(
                              color: Colors.white.withValues(alpha: 0.88),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${(progress * 100).round()}%',
                        style: textTheme.labelLarge?.copyWith(color: Colors.white),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: Colors.white.withValues(alpha: 0.24),
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 14),
                // Numbered step indicator strip
                Row(
                  children: List.generate(totalSteps, (index) {
                    final done = bookmarks.isStepCompleted(_selectedGuideId, index);
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(right: index == totalSteps - 1 ? 0 : 6),
                        child: Container(
                          height: 30,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: done
                                ? AppColors.successGreen
                                : Colors.white.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: done
                              ? const Icon(Icons.check_rounded, size: 16, color: Colors.white)
                              : Text(
                                  '${index + 1}',
                                  style: textTheme.labelSmall?.copyWith(color: Colors.white),
                                ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Switcher between general journey & specific services
          SizedBox(
            height: 46,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                FilterChip(
                  selected: isGeneral,
                  showCheckmark: false,
                  label: Text(
                    'All-in-One Journey',
                    style: TextStyle(
                      color: isGeneral ? colors.onPrimary : colors.onSurface,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  onSelected: (_) => setState(
                    () => _selectedGuideId = GuidanceDataService.generalJourneyId,
                  ),
                ),
                const SizedBox(width: 8),
                ...SeedCatalogService.services.map((service) {
                  final selected = _selectedGuideId == service.id;
                  final shortLabel = service.title.replaceAll(' (Sample)', '');
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      selected: selected,
                      showCheckmark: false,
                      label: Text(
                        shortLabel,
                        style: TextStyle(
                          color: selected ? colors.onPrimary : colors.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onSelected: (_) => setState(() => _selectedGuideId = service.id),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 16),

          if (isGeneral)
            ...List.generate(GuidanceDataService.stages.length, (index) {
              final stage = GuidanceDataService.stages[index];
              final isCompleted = bookmarks.isStepCompleted(
                GuidanceDataService.generalJourneyId,
                index,
              );
              return Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _StageCard(
                  stage: stage,
                  isCompleted: isCompleted,
                  onToggle: () => bookmarks.toggleStep(
                    GuidanceDataService.generalJourneyId,
                    index,
                  ),
                ),
              );
            })
          else if (selectedService != null)
            _ServiceProcedureGuide(
              service: selectedService,
              bookmarks: bookmarks,
            ),
        ],
      ),
    );
  }
}

class _StageCard extends StatelessWidget {
  const _StageCard({
    required this.stage,
    required this.isCompleted,
    required this.onToggle,
  });

  final GuidanceStage stage;
  final bool isCompleted;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: onToggle,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isCompleted ? AppColors.successGreen : colors.primary,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: isCompleted
                        ? const Icon(Icons.check_rounded, color: Colors.white, size: 22)
                        : Text(
                            '${stage.stageNumber}',
                            style: textTheme.titleMedium?.copyWith(color: colors.onPrimary),
                          ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'STEP ${stage.stageNumber}',
                        style: textTheme.labelSmall?.copyWith(
                          color: isCompleted ? AppColors.successGreen : colors.primary,
                          letterSpacing: 0.7,
                        ),
                      ),
                      Text(stage.title, style: textTheme.titleMedium),
                      const SizedBox(height: 2),
                      Text(stage.subtitle, style: textTheme.bodySmall),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: isCompleted ? 'Mark incomplete' : 'Mark step done',
                  onPressed: onToggle,
                  icon: Icon(
                    isCompleted ? Icons.check_circle_rounded : Icons.circle_outlined,
                    color: isCompleted ? AppColors.successGreen : colors.outline,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(stage.description, style: textTheme.bodyMedium),
            const SizedBox(height: 12),
            ...stage.checklist.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.check_circle_outline_rounded, size: 18, color: colors.primary),
                    const SizedBox(width: 8),
                    Expanded(child: Text(item, style: textTheme.bodySmall?.copyWith(color: colors.onSurface))),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: colors.primaryContainer.withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.lightbulb_outline_rounded, size: 18, color: colors.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Tip: ${stage.tip}',
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onPrimaryContainer,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (stage.actionLabel != null && stage.actionRoute != null) ...[
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () => Navigator.of(context).pushNamed(stage.actionRoute!),
                  icon: Text(stage.actionLabel!),
                  label: const Icon(Icons.arrow_forward_rounded, size: 18),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ServiceProcedureGuide extends StatelessWidget {
  const _ServiceProcedureGuide({
    required this.service,
    required this.bookmarks,
  });

  final ServiceProcedure service;
  final BookmarkProvider bookmarks;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                Chip(label: Text(service.mode.label)),
                Chip(label: Text(service.estimatedTime)),
              ],
            ),
            const SizedBox(height: 10),
            Text(service.title, style: textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(service.agency, style: textTheme.bodySmall),
            const SizedBox(height: 10),
            Text(service.summary, style: textTheme.bodyMedium),
            const SizedBox(height: 14),
            Text(
              'Tap each step to track your progress:',
              style: textTheme.labelMedium?.copyWith(color: colors.primary),
            ),
            const SizedBox(height: 10),
            ...List.generate(
              service.steps.length,
              (index) => StepTile(
                stepNumber: index + 1,
                description: service.steps[index],
                completed: bookmarks.isStepCompleted(service.id, index),
                onToggle: () => bookmarks.toggleStep(service.id, index),
              ),
            ),
            const SizedBox(height: 6),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => Navigator.of(context).pushNamed(
                  AppRoutes.serviceDetail,
                  arguments: service,
                ),
                icon: const Text('View full checklist & fees'),
                label: const Icon(Icons.arrow_forward_rounded, size: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
