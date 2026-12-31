import 'package:material_ui/material_ui.dart';

import '../routes/app_routes.dart';
import '../services/seed_catalog_service.dart';
import '../widgets/category_card.dart';

class SchemeCategoriesScreen extends StatelessWidget {
  const SchemeCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final categories = SeedCatalogService.schemeCategories;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scheme Categories'),
        actions: [
          IconButton(
            tooltip: 'Search',
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.search),
            icon: const Icon(Icons.search_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          Text(
            'Explore ${categories.length} organized categories to find benefits, eligibility rules, and simple application steps.',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          ...categories.map(
            (category) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: CategoryCard(
                category: category,
                schemeCount: SeedCatalogService.schemesInCategory(category.id).length,
                onTap: () => Navigator.of(context).pushNamed(
                  AppRoutes.categorySchemes,
                  arguments: category,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
