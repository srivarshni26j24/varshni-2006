import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/category_item.dart';
import '../providers/bookmark_provider.dart';
import '../routes/app_routes.dart';
import '../services/seed_catalog_service.dart';
import '../theme/app_colors.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/scheme_card.dart';

class CategorySchemesScreen extends StatelessWidget {
  const CategorySchemesScreen({super.key, required this.category});

  final CategoryItem category;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bookmarks = context.watch<BookmarkProvider>();
    final schemes = SeedCatalogService.schemesInCategory(category.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(category.label),
        actions: [
          IconButton(
            tooltip: 'Search',
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.search),
            icon: const Icon(Icons.search_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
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
            child: Row(
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(category.icon, size: 30, color: Colors.white),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category.label,
                        style: textTheme.headlineSmall?.copyWith(color: Colors.white),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        category.description,
                        style: textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            schemes.length == 1
                ? '1 scheme available'
                : '${schemes.length} schemes available',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          if (schemes.isEmpty)
            const EmptyStateView(
              icon: Icons.account_balance_outlined,
              title: 'No schemes added yet',
              subtitle: 'New verified schemes for this category will appear here soon.',
            )
          else
            ...schemes.map(
              (scheme) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: SchemeCard(
                  scheme: scheme,
                  isSaved: bookmarks.isSchemeSaved(scheme.id),
                  onTap: () => Navigator.of(context).pushNamed(
                    AppRoutes.schemeDetail,
                    arguments: scheme,
                  ),
                  onToggleSave: () => bookmarks.toggleScheme(scheme.id),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
