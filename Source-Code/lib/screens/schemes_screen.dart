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
    final textTheme = Theme.of(context).textTheme;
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: Text(
              'Pick a category to explore benefits, eligibility, and required papers.',
              style: textTheme.bodySmall,
            ),
          ),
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
                    subtitle: 'Sample entries are shown for now. Tap below to view all available schemes.',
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
        ],
      ),
    );
  }
}
