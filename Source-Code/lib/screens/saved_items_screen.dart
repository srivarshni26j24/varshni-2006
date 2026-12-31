import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/bookmark_provider.dart';
import '../routes/app_routes.dart';
import '../services/app_localizations.dart';
import '../services/faq_data_service.dart';
import '../services/learning_data_service.dart';
import '../services/seed_catalog_service.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/scheme_card.dart';
import '../widgets/service_card.dart';

enum _SavedFilter {
  all('All'),
  schemes('Schemes'),
  guides('Guides'),
  reference('Reference');

  const _SavedFilter(this.label);
  final String label;
}

class SavedItemsScreen extends StatefulWidget {
  const SavedItemsScreen({super.key});

  @override
  State<SavedItemsScreen> createState() => _SavedItemsScreenState();
}

class _SavedItemsScreenState extends State<SavedItemsScreen> {
  _SavedFilter _filter = _SavedFilter.all;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final bookmarks = context.watch<BookmarkProvider>();
    final l10n = context.l10n;

    final savedSchemes = SeedCatalogService.schemes
        .where((s) => bookmarks.isSchemeSaved(s.id))
        .toList();
    final savedServices = SeedCatalogService.services
        .where((s) => bookmarks.isServiceSaved(s.id))
        .toList();
    final savedLearning = <({int index, dynamic topic})>[
      for (var i = 0; i < LearningDataService.topics.length; i++)
        if (bookmarks.isLearningSaved(LearningDataService.topics[i].id))
          (index: i, topic: LearningDataService.topics[i]),
    ];
    final savedFaqs = FaqDataService.faqs
        .where((f) => bookmarks.isFaqSaved(f.id))
        .toList();

    final allEmpty = savedSchemes.isEmpty &&
        savedServices.isEmpty &&
        savedLearning.isEmpty &&
        savedFaqs.isEmpty;

    final showSchemes = _filter == _SavedFilter.all || _filter == _SavedFilter.schemes;
    final showGuides = _filter == _SavedFilter.all || _filter == _SavedFilter.guides;
    final showReference = _filter == _SavedFilter.all || _filter == _SavedFilter.reference;

    final visibleSchemes = showSchemes ? savedSchemes : const [];
    final visibleServices = showGuides ? savedServices : const [];
    final visibleLearning = showGuides ? savedLearning : const [];
    final visibleFaqs = showReference ? savedFaqs : const [];
    final filteredEmpty = visibleSchemes.isEmpty &&
        visibleServices.isEmpty &&
        visibleLearning.isEmpty &&
        visibleFaqs.isEmpty;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.titleSavedItems)),
      body: allEmpty
          ? const EmptyStateView(
              icon: Icons.bookmarks_outlined,
              title: 'Nothing saved yet',
              subtitle:
                  'Tap the bookmark icon on any scheme, learning guide, service, or FAQ to save it offline.',
            )
          : Column(
              children: [
                const SizedBox(height: 6),
                SizedBox(
                  height: 46,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _SavedFilter.values.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final f = _SavedFilter.values[index];
                      final selected = _filter == f;
                      return FilterChip(
                        selected: selected,
                        showCheckmark: false,
                        label: Text(
                          f.label,
                          style: TextStyle(
                            color: selected ? colors.onPrimary : colors.onSurface,
                            fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                          ),
                        ),
                        onSelected: (_) => setState(() => _filter = f),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: filteredEmpty
                      ? EmptyStateView(
                          icon: Icons.bookmark_border_rounded,
                          title: 'No saved ${_filter.label.toLowerCase()} yet',
                          subtitle: 'Switch back to All to view your other saved items.',
                          actionLabel: 'Show all',
                          onAction: () => setState(() => _filter = _SavedFilter.all),
                        )
                      : ListView(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                          children: [
                            if (visibleSchemes.isNotEmpty) ...[
                              Text(
                                'Saved Schemes (${visibleSchemes.length})',
                                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                              ),
                              const SizedBox(height: 10),
                              ...visibleSchemes.map(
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
                              const SizedBox(height: 6),
                            ],
                            if (visibleLearning.isNotEmpty) ...[
                              Text(
                                'Saved Learning Guides (${visibleLearning.length})',
                                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                              ),
                              const SizedBox(height: 10),
                              ...visibleLearning.map(
                                (entry) => Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: Card(
                                    clipBehavior: Clip.antiAlias,
                                    child: ListTile(
                                      leading: Container(
                                        width: 44,
                                        height: 44,
                                        decoration: BoxDecoration(
                                          color: colors.primaryContainer,
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Icon(entry.topic.icon, color: colors.primary),
                                      ),
                                      title: Text(
                                        entry.topic.title,
                                        style: textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      subtitle: Text(
                                        '${entry.topic.badge} • ${entry.topic.readTime}',
                                        style: textTheme.bodySmall,
                                      ),
                                      trailing: IconButton(
                                        tooltip: 'Remove guide bookmark',
                                        onPressed: () =>
                                            bookmarks.toggleLearning(entry.topic.id),
                                        icon: Icon(
                                          Icons.bookmark_rounded,
                                          color: colors.primary,
                                        ),
                                      ),
                                      onTap: () => Navigator.of(context).pushNamed(
                                        AppRoutes.learningDetail,
                                        arguments: {
                                          'topic': entry.topic,
                                          'index': entry.index,
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                            ],
                            if (visibleServices.isNotEmpty) ...[
                              Text(
                                'Saved Service Guides (${visibleServices.length})',
                                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                              ),
                              const SizedBox(height: 10),
                              ...visibleServices.map(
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
                              const SizedBox(height: 6),
                            ],
                            if (visibleFaqs.isNotEmpty) ...[
                              Text(
                                'Saved Reference Answers (${visibleFaqs.length})',
                                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                              ),
                              const SizedBox(height: 10),
                              ...visibleFaqs.map(
                                (faq) => Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: Card(
                                    child: Padding(
                                      padding: const EdgeInsets.all(14),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  faq.question,
                                                  style: textTheme.titleSmall?.copyWith(
                                                    fontWeight: FontWeight.w800,
                                                  ),
                                                ),
                                              ),
                                              IconButton(
                                                tooltip: 'Remove reference bookmark',
                                                onPressed: () => bookmarks.toggleFaq(faq.id),
                                                icon: Icon(
                                                  Icons.bookmark_rounded,
                                                  color: colors.primary,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            faq.answer,
                                            style: textTheme.bodySmall?.copyWith(
                                              color: colors.onSurfaceVariant,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                ),
              ],
            ),
    );
  }
}
