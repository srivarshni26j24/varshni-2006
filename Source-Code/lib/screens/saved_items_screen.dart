import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/bookmark_provider.dart';
import '../routes/app_routes.dart';
import '../services/seed_catalog_service.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/scheme_card.dart';
import '../widgets/service_card.dart';

class SavedItemsScreen extends StatelessWidget {
  const SavedItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookmarks = context.watch<BookmarkProvider>();
    final savedSchemes = SeedCatalogService.schemes
        .where((s) => bookmarks.isSchemeSaved(s.id))
        .toList();
    final savedServices = SeedCatalogService.services
        .where((s) => bookmarks.isServiceSaved(s.id))
        .toList();
    final isEmpty = savedSchemes.isEmpty && savedServices.isEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Items')),
      body: isEmpty
          ? const EmptyStateView(
              icon: Icons.bookmarks_outlined,
              title: 'Nothing saved yet',
              subtitle: 'Tap the bookmark icon on any scheme or procedure to keep it ready offline.',
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              children: [
                if (savedSchemes.isNotEmpty) ...[
                  Text(
                    'Schemes (${savedSchemes.length})',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  ...savedSchemes.map(
                    (scheme) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: SchemeCard(
                        scheme: scheme,
                        isSaved: true,
                        onTap: () => Navigator.of(context).pushNamed(
                          AppRoutes.schemeDetail,
                          arguments: scheme,
                        ),
                        onToggleSave: () => bookmarks.toggleScheme(scheme.id),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                if (savedServices.isNotEmpty) ...[
                  Text(
                    'Services (${savedServices.length})',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  ...savedServices.map(
                    (service) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: ServiceCard(
                        service: service,
                        isSaved: true,
                        onTap: () => Navigator.of(context).pushNamed(
                          AppRoutes.serviceDetail,
                          arguments: service,
                        ),
                        onToggleSave: () => bookmarks.toggleService(service.id),
                      ),
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}
