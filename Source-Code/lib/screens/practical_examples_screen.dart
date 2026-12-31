import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../models/practical_example.dart';
import '../services/app_localizations.dart';
import '../services/examples_data_service.dart';
import '../services/seed_catalog_service.dart';
import '../theme/app_colors.dart';
import '../widgets/category_chip_bar.dart';
import '../widgets/empty_state_view.dart';

class PracticalExamplesScreen extends StatefulWidget {
  const PracticalExamplesScreen({super.key});

  @override
  State<PracticalExamplesScreen> createState() => _PracticalExamplesScreenState();
}

class _PracticalExamplesScreenState extends State<PracticalExamplesScreen> {
  String _selectedCategoryId = AppConstants.categoryAll;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = context.l10n;
    final examples = ExamplesDataService.byCategory(_selectedCategoryId);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.titlePracticalExamples)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: Container(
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.lightbulb_outline_rounded, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'FICTIONAL EXAMPLES • LEARNING GUIDE',
                            style: textTheme.labelSmall?.copyWith(
                              color: Colors.white,
                              fontSize: 10,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'See how people use schemes in real life',
                          style: textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Fictional stories showing eligibility checks, document prep, and application steps.',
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
          ),
          CategoryChipBar(
            categories: SeedCatalogService.categories,
            selectedId: _selectedCategoryId,
            onSelected: (id) => setState(() => _selectedCategoryId = id),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: examples.isEmpty
                ? EmptyStateView(
                    icon: Icons.lightbulb_outline_rounded,
                    title: 'No examples in this category yet',
                    subtitle: 'Switch back to All to read all fictional case studies.',
                    actionLabel: 'Show all examples',
                    onAction: () => setState(() => _selectedCategoryId = AppConstants.categoryAll),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                    itemCount: examples.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 14),
                    itemBuilder: (context, index) => _ExampleStudyCard(example: examples[index]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _ExampleStudyCard extends StatelessWidget {
  const _ExampleStudyCard({required this.example});

  final PracticalExample example;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final statusColor = example.likelyQualifies ? AppColors.successGreen : colors.error;
    final statusText = example.likelyQualifies
        ? 'Eligible in this example'
        : 'Not eligible in this example';

    return Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        initiallyExpanded: example.id == 'ex-edu-anita',
        shape: const Border(),
        collapsedShape: const Border(),
        iconColor: colors.primary,
        collapsedIconColor: colors.primary,
        tilePadding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: colors.primaryContainer,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(example.icon, color: colors.primary, size: 24),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                if (example.isFictional)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: colors.secondaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'FICTIONAL EXAMPLE',
                      style: textTheme.labelSmall?.copyWith(
                        color: colors.onSecondaryContainer,
                        fontSize: 10,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    SeedCatalogService.categoryLabel(example.categoryId),
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.primary,
                      fontSize: 10,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              example.title,
              style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            '${example.personaName} • ${example.personaRole}',
            style: textTheme.bodySmall,
          ),
        ),
        children: [
          // 1. Sample eligibility situation
          _SubSection(
            icon: Icons.checklist_rounded,
            title: '1. Sample eligibility situation',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    statusText,
                    style: textTheme.labelSmall?.copyWith(color: statusColor, fontSize: 11),
                  ),
                ),
                const SizedBox(height: 8),
                Text(example.eligibilitySituation, style: textTheme.bodyMedium),
                const SizedBox(height: 4),
                Text(
                  example.eligibilityReason,
                  style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // 2. Document preparation example
          _SubSection(
            icon: Icons.folder_copy_outlined,
            title: '2. Document preparation example',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: example.documentPreparation
                  .map(
                    (step) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.check_circle_outline_rounded, size: 17, color: colors.primary),
                          const SizedBox(width: 8),
                          Expanded(child: Text(step, style: textTheme.bodySmall?.copyWith(color: colors.onSurface))),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 12),

          // 3. Application procedure demonstration
          _SubSection(
            icon: Icons.route_rounded,
            title: '3. Application procedure demonstration',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(example.procedureDemo.length, (i) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: colors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${i + 1}',
                          style: textTheme.labelSmall?.copyWith(color: colors.onPrimary, fontSize: 11),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          example.procedureDemo[i],
                          style: textTheme.bodySmall?.copyWith(color: colors.onSurface),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 12),

          // Key takeaway
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colors.primaryContainer.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lightbulb_rounded, size: 18, color: colors.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Key takeaway: ${example.keyTakeaway}',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onPrimaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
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

class _SubSection extends StatelessWidget {
  const _SubSection({
    required this.icon,
    required this.title,
    required this.child,
  });

  final IconData icon;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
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
          Row(
            children: [
              Icon(icon, size: 18, color: colors.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: textTheme.titleSmall?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}
