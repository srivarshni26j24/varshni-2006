import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/service_procedure_model.dart';
import '../providers/bookmark_provider.dart';
import '../routes/app_routes.dart';
import '../services/seed_catalog_service.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/service_card.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  ServiceMode? _selectedMode;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final bookmarks = context.watch<BookmarkProvider>();
    final filteredServices = _selectedMode == null
        ? SeedCatalogService.services
        : SeedCatalogService.services.where((s) => s.mode == _selectedMode).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Service Procedures'),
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
              'Step-by-step instructions to complete common services smoothly.',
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
                  selected: _selectedMode == null,
                  showCheckmark: false,
                  label: Text(
                    'All modes',
                    style: TextStyle(
                      color: _selectedMode == null ? colors.onPrimary : colors.onSurface,
                      fontWeight: _selectedMode == null ? FontWeight.w700 : FontWeight.w600,
                    ),
                  ),
                  onSelected: (_) => setState(() => _selectedMode = null),
                ),
                const SizedBox(width: 8),
                ...ServiceMode.values.map(
                  (mode) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      selected: _selectedMode == mode,
                      showCheckmark: false,
                      label: Text(
                        mode.label,
                        style: TextStyle(
                          color: _selectedMode == mode ? colors.onPrimary : colors.onSurface,
                          fontWeight: _selectedMode == mode ? FontWeight.w700 : FontWeight.w600,
                        ),
                      ),
                      onSelected: (_) => setState(() => _selectedMode = mode),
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
                    subtitle: 'Switch back to All modes to view every available guide.',
                    actionLabel: 'Show all',
                    onAction: () => setState(() => _selectedMode = null),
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
      ),
    );
  }
}
