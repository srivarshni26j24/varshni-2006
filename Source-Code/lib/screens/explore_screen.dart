import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../models/service_procedure_model.dart';
import '../providers/bookmark_provider.dart';
import '../routes/app_routes.dart';
import '../services/app_localizations.dart';
import '../services/seed_catalog_service.dart';
import '../widgets/category_chip_bar.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/scheme_card.dart';
import '../widgets/service_card.dart';

enum ExploreTab { schemes, services }

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({
    super.key,
    required this.activeTab,
    required this.onTabChanged,
    required this.selectedCategoryId,
    required this.onCategoryChanged,
    required this.selectedMode,
    required this.onModeChanged,
  });

  final ExploreTab activeTab;
  final ValueChanged<ExploreTab> onTabChanged;
  final String selectedCategoryId;
  final ValueChanged<String> onCategoryChanged;
  final ServiceMode? selectedMode;
  final ValueChanged<ServiceMode?> onModeChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final bookmarks = context.watch<BookmarkProvider>();
    final l10n = context.l10n;

    final filteredSchemes = selectedCategoryId == AppConstants.categoryAll
        ? SeedCatalogService.schemes
        : SeedCatalogService.schemes
            .where((scheme) => scheme.categoryId == selectedCategoryId)
            .toList();

    final filteredServices = selectedMode == null
        ? SeedCatalogService.services
        : SeedCatalogService.services.where((s) => s.mode == selectedMode).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.titleExplore),
        actions: [
          IconButton(
            tooltip: l10n.search,
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.search),
            icon: const Icon(Icons.search_rounded),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: SizedBox(
              width: double.infinity,
              child: SegmentedButton<ExploreTab>(
                segments: [
                  ButtonSegment(
                    value: ExploreTab.schemes,
                    icon: const Icon(Icons.account_balance_outlined),
                    label: Text(l10n.titleSchemes),
                  ),
                  ButtonSegment(
                    value: ExploreTab.services,
                    icon: const Icon(Icons.assignment_outlined),
                    label: Text(l10n.titleServices),
                  ),
                ],
                selected: {activeTab},
                onSelectionChanged: (selection) => onTabChanged(selection.first),
              ),
            ),
          ),
          if (activeTab == ExploreTab.schemes) ...[
            CategoryChipBar(
              categories: SeedCatalogService.categories,
              selectedId: selectedCategoryId,
              onSelected: onCategoryChanged,
            ),
            const SizedBox(height: 12),
            Expanded(
              child: filteredSchemes.isEmpty
                  ? EmptyStateView(
                      icon: Icons.filter_alt_off_outlined,
                      title: 'No schemes in this category yet',
                      subtitle: 'Sample entries are shown for now. Tap below to view all schemes.',
                      actionLabel: 'Show all schemes',
                      onAction: () => onCategoryChanged(AppConstants.categoryAll),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                      itemCount: filteredSchemes.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 14),
                      itemBuilder: (context, index) {
                        final scheme = filteredSchemes[index];
                        return SchemeCard(
                          scheme: scheme,
                          isSaved: bookmarks.isSchemeSaved(scheme.id),
                          onTap: () => Navigator.of(context).pushNamed(
                            AppRoutes.schemeDetail,
                            arguments: scheme,
                          ),
                          onToggleSave: () => bookmarks.toggleScheme(scheme.id),
                        );
                      },
                    ),
            ),
          ] else ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  leading: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.route_rounded, color: colors.primary),
                  ),
                  title: Text('5-step application guide', style: textTheme.titleSmall),
                  subtitle: const Text('Track every stage from start to approval'),
                  trailing: Icon(Icons.chevron_right_rounded, color: colors.primary),
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.guidance),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Text(
                'Filter procedures by how you apply.',
                style: textTheme.bodySmall,
              ),
            ),
            SizedBox(
              height: 50,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  FilterChip(
                    selected: selectedMode == null,
                    showCheckmark: false,
                    label: Text(
                      'All modes',
                      style: TextStyle(
                        color: selectedMode == null ? colors.onPrimary : colors.onSurface,
                        fontWeight: selectedMode == null ? FontWeight.w700 : FontWeight.w600,
                      ),
                    ),
                    onSelected: (_) => onModeChanged(null),
                  ),
                  const SizedBox(width: 8),
                  ...ServiceMode.values.map(
                    (mode) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        selected: selectedMode == mode,
                        showCheckmark: false,
                        label: Text(
                          mode.label,
                          style: TextStyle(
                            color: selectedMode == mode ? colors.onPrimary : colors.onSurface,
                            fontWeight: selectedMode == mode ? FontWeight.w700 : FontWeight.w600,
                          ),
                        ),
                        onSelected: (_) => onModeChanged(mode),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: filteredServices.isEmpty
                  ? EmptyStateView(
                      icon: Icons.assignment_late_outlined,
                      title: 'No procedures match this mode',
                      subtitle: 'Switch back to All modes to view available guides.',
                      actionLabel: 'Show all',
                      onAction: () => onModeChanged(null),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                      itemCount: filteredServices.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 14),
                      itemBuilder: (context, index) {
                        final service = filteredServices[index];
                        return ServiceCard(
                          service: service,
                          isSaved: bookmarks.isServiceSaved(service.id),
                          onTap: () => Navigator.of(context).pushNamed(
                            AppRoutes.serviceDetail,
                            arguments: service,
                          ),
                          onToggleSave: () => bookmarks.toggleService(service.id),
                        );
                      },
                    ),
            ),
          ],
        ],
      ),
    );
  }
}
