import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../providers/bookmark_provider.dart';
import '../routes/app_routes.dart';
import '../services/seed_catalog_service.dart';
import '../widgets/category_chip_bar.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/scheme_card.dart';

class SchemesScreen extends StatelessWidget {
  const SchemesScreen({
    super.key,
    required this.selectedCategoryId,
    required this.onCategoryChanged,
  });

  final String selectedCategoryId;
  final ValueChanged<String> onCategoryChanged;

  @override
  Widget build(BuildContext context) {
    final bookmarks = context.watch<BookmarkProvider>();
    final filteredSchemes = selectedCategoryId == AppConstants.categoryAll
        ? SeedCatalogService.schemes
        : SeedCatalogService.schemes
            .where((scheme) => scheme.categoryId == selectedCategoryId)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Government Schemes'),
        actions: [
          IconButton(
            tooltip: 'Search',
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.search),
            icon: const Icon(Icons.search_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 6),
          CategoryChipBar(
            categories: SeedCatalogService.categories,
            selectedId: selectedCategoryId,
            onSelected: onCategoryChanged,
          ),
          const SizedBox(height: 10),
          Expanded(
            child: filteredSchemes.isEmpty
                ? EmptyStateView(
                    icon: Icons.filter_alt_off_outlined,
                    title: 'No schemes in this category yet',
                    subtitle: 'Sample entries are shown for Phase 1 foundation. Try switching back to All.',
                    actionLabel: 'Show all schemes',
                    onAction: () => onCategoryChanged(AppConstants.categoryAll),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: filteredSchemes.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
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
        ],
      ),
    );
  }
}
