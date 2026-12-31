import 'package:material_ui/material_ui.dart';

import '../routes/app_routes.dart';
import '../services/app_localizations.dart';
import '../services/seed_catalog_service.dart';
import '../widgets/category_card.dart';

class SchemeCategoriesScreen extends StatelessWidget {
  const SchemeCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final categories = SeedCatalogService.schemeCategories;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.titleCategories),
        actions: [
          IconButton(
            tooltip: l10n.search,
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.search),
            icon: const Icon(Icons.search_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          Text(
            l10n.t(
              'Explore ${categories.length} organized categories to find benefits, eligibility rules, and simple application steps.',
              'பயன்கள், தகுதி விதிகள் மற்றும் எளிய விண்ணப்ப படிகளைக் கண்டறிய ${categories.length} வகைகளை ஆராயுங்கள்.',
            ),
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
