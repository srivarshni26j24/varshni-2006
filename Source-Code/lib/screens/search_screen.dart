import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/bookmark_provider.dart';
import '../routes/app_routes.dart';
import '../services/seed_catalog_service.dart';
import '../utils/validators.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/scheme_card.dart';
import '../widgets/service_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final normalized = Validators.normalizeQuery(_query);
    final bookmarks = context.watch<BookmarkProvider>();

    final matchedSchemes = SeedCatalogService.schemes.where((s) {
      if (normalized.isEmpty) return true;
      return s.title.toLowerCase().contains(normalized) ||
          s.department.toLowerCase().contains(normalized) ||
          s.summary.toLowerCase().contains(normalized);
    }).toList();

    final matchedServices = SeedCatalogService.services.where((s) {
      if (normalized.isEmpty) return true;
      return s.title.toLowerCase().contains(normalized) ||
          s.agency.toLowerCase().contains(normalized) ||
          s.summary.toLowerCase().contains(normalized);
    }).toList();

    final noResults = matchedSchemes.isEmpty && matchedServices.isEmpty;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: TextField(
            controller: _controller,
            autofocus: true,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search schemes or procedures...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      onPressed: () {
                        _controller.clear();
                        setState(() => _query = '');
                      },
                      icon: const Icon(Icons.close_rounded),
                    ),
            ),
            onChanged: (value) => setState(() => _query = value),
          ),
        ),
      ),
      body: noResults
          ? EmptyStateView(
              icon: Icons.search_off_rounded,
              title: 'No matching results',
              subtitle: 'Try searching for a keyword like "health", "income", or "address".',
              actionLabel: 'Clear search',
              onAction: () {
                _controller.clear();
                setState(() => _query = '');
              },
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              children: [
                if (matchedSchemes.isNotEmpty) ...[
                  Text(
                    'Schemes (${matchedSchemes.length})',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  ...matchedSchemes.map(
                    (scheme) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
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
                if (matchedServices.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    'Service Procedures (${matchedServices.length})',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  ...matchedServices.map(
                    (service) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: ServiceCard(
                        service: service,
                        isSaved: bookmarks.isServiceSaved(service.id),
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
