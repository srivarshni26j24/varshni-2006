import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/faq_item.dart';
import '../providers/bookmark_provider.dart';
import '../services/app_localizations.dart';
import '../services/faq_data_service.dart';
import '../theme/app_colors.dart';
import '../widgets/empty_state_view.dart';

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedTopic = FaqDataService.topicAll;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _query = '';
      _selectedTopic = FaqDataService.topicAll;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = context.l10n;

    final filtered = FaqDataService.filter(topic: _selectedTopic, query: _query);
    final topicsToShow = _selectedTopic == FaqDataService.topicAll
        ? FaqDataService.topics
        : FaqDataService.topics.where((t) => t.id == _selectedTopic).toList();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.titleFaq)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 6, 16, 32),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? const [Color(0xFF163D6E), Color(0xFF0E2A4D)]
                    : const [AppColors.primaryBlue, AppColors.accentSky],
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.quiz_outlined, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Simple answers to common questions',
                        style: textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Organized by eligibility, benefits, documents, procedures, and important rules.',
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Search bar
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search questions or keywords...',
              prefixIcon: Icon(Icons.search_rounded, color: colors.primary),
              suffixIcon: _query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                      icon: const Icon(Icons.close_rounded),
                    ),
            ),
          ),
          const SizedBox(height: 12),

          // Topic chips
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                FilterChip(
                  selected: _selectedTopic == FaqDataService.topicAll,
                  showCheckmark: false,
                  label: Text(
                    'All topics',
                    style: TextStyle(
                      color: _selectedTopic == FaqDataService.topicAll
                          ? colors.onPrimary
                          : colors.onSurface,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  onSelected: (_) => setState(() => _selectedTopic = FaqDataService.topicAll),
                ),
                const SizedBox(width: 8),
                ...FaqDataService.topics.map((topic) {
                  final selected = _selectedTopic == topic.id;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      selected: selected,
                      showCheckmark: false,
                      avatar: Icon(
                        topic.icon,
                        size: 17,
                        color: selected ? colors.onPrimary : colors.primary,
                      ),
                      label: Text(
                        topic.label,
                        style: TextStyle(
                          color: selected ? colors.onPrimary : colors.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onSelected: (_) => setState(() => _selectedTopic = topic.id),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 16),

          if (filtered.isEmpty)
            EmptyStateView(
              icon: Icons.help_outline_rounded,
              title: 'No matching questions',
              subtitle: 'Try another keyword or reset topic filters.',
              actionLabel: 'Reset filters',
              onAction: _resetFilters,
            )
          else
            ...topicsToShow.map((topicGroup) {
              final groupItems = filtered.where((f) => f.topic == topicGroup.id).toList();
              if (groupItems.isEmpty) return const SizedBox.shrink();

              return Padding(
                padding: const EdgeInsets.only(bottom: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            color: colors.primaryContainer,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(topicGroup.icon, size: 18, color: colors.primary),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          topicGroup.label,
                          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ...groupItems.map((faq) => _FaqTile(faq: faq)),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}

class _FaqTile extends StatelessWidget {
  const _FaqTile({required this.faq});

  final FaqItem faq;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final bookmarks = context.watch<BookmarkProvider>();
    final isSaved = bookmarks.isFaqSaved(faq.id);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: ExpansionTile(
          shape: const Border(),
          collapsedShape: const Border(),
          iconColor: colors.primary,
          collapsedIconColor: colors.primary,
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          title: Text(
            faq.question,
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                faq.answer,
                style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => bookmarks.toggleFaq(faq.id),
                icon: Icon(
                  isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                  size: 18,
                ),
                label: Text(isSaved ? 'Saved to reference' : 'Save reference'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
