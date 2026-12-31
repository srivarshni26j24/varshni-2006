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
        children: [
          const SizedBox(height: 6),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                FilterChip(
                  selected: _selectedMode == null,
                  showCheckmark: false,
                  label: const Text('All modes'),
                  onSelected: (_) => setState(() => _selectedMode = null),
                ),
                const SizedBox(width: 8),
                ...ServiceMode.values.map(
                  (mode) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      selected: _selectedMode == mode,
                      showCheckmark: false,
                      label: Text(mode.label),
                      onSelected: (_) => setState(() => _selectedMode = mode),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: filteredServices.isEmpty
                ? EmptyStateView(
                    icon: Icons.assignment_late_outlined,
                    title: 'No procedures match this mode',
                    subtitle: 'Switch back to All modes to view available sample guides.',
                    actionLabel: 'Show all',
                    onAction: () => setState(() => _selectedMode = null),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: filteredServices.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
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
