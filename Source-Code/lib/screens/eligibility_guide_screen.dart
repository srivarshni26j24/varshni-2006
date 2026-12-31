import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../routes/app_routes.dart';
import '../services/app_localizations.dart';
import '../services/eligibility_data_service.dart';
import '../services/seed_catalog_service.dart';
import '../theme/app_colors.dart';
import '../widgets/category_chip_bar.dart';
import '../widgets/eligibility_breakdown.dart';

class EligibilityGuideScreen extends StatefulWidget {
  const EligibilityGuideScreen({super.key});

  @override
  State<EligibilityGuideScreen> createState() => _EligibilityGuideScreenState();
}

class _EligibilityGuideScreenState extends State<EligibilityGuideScreen> {
  String _selectedCategoryId = AppConstants.categoryAll;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = context.l10n;
    final schemes = SeedCatalogService.schemesInCategory(_selectedCategoryId);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.titleEligibilityGuide)),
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
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.checklist_rounded, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Understand who may qualify',
                          style: textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Compare age, income, occupation, location, and simple examples for each scheme.',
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
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
              itemCount: schemes.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final scheme = schemes[index];
                final details = EligibilityDataService.forSchemeId(scheme.id);
                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: ExpansionTile(
                    initiallyExpanded: index == 0,
                    shape: const Border(),
                    collapsedShape: const Border(),
                    iconColor: colors.primary,
                    collapsedIconColor: colors.primary,
                    tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    title: Text(
                      scheme.title,
                      style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(
                        '${SeedCatalogService.categoryLabel(scheme.categoryId)} • ${scheme.shortEligibility}',
                        style: textTheme.bodySmall,
                      ),
                    ),
                    children: [
                      EligibilityBreakdown(details: details),
                      const SizedBox(height: 6),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton.icon(
                          onPressed: () => Navigator.of(context).pushNamed(
                            AppRoutes.schemeDetail,
                            arguments: scheme,
                          ),
                          icon: const Text('Open full scheme guide'),
                          label: const Icon(Icons.arrow_forward_rounded, size: 18),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
