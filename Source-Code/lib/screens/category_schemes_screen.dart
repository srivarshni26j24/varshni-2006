import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/category_item.dart';
import '../models/scheme_model.dart';
import '../providers/bookmark_provider.dart';
import '../routes/app_routes.dart';
import '../services/seed_catalog_service.dart';
import '../theme/app_colors.dart';
import '../utils/validators.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/scheme_card.dart';

class CategorySchemesScreen extends StatefulWidget {
  const CategorySchemesScreen({super.key, required this.category});

  final CategoryItem category;

  @override
  State<CategorySchemesScreen> createState() => _CategorySchemesScreenState();
}

class _CategorySchemesScreenState extends State<CategorySchemesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String? _selectedMode; // null = All modes
  String? _selectedTag; // null = All audiences
  SchemeSortOption _sortOption = SchemeSortOption.recommended;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters() {
    setState(() {
      _searchController.clear();
      _query = '';
      _selectedMode = null;
      _selectedTag = null;
      _sortOption = SchemeSortOption.recommended;
    });
  }

  List<GovernmentScheme> _filteredAndSorted(List<GovernmentScheme> baseSchemes) {
    final normalized = Validators.normalizeQuery(_query);

    final filtered = baseSchemes.where((scheme) {
      if (_selectedMode != null && scheme.applicationMode != _selectedMode) {
        return false;
      }
      if (_selectedTag != null && !scheme.tags.contains(_selectedTag)) {
        return false;
      }
      if (normalized.isNotEmpty) {
        final haystack = [
          scheme.title,
          scheme.department,
          scheme.summary,
          scheme.benefitHighlight,
          scheme.shortEligibility,
          ...scheme.tags,
        ].join(' ').toLowerCase();
        if (!haystack.contains(normalized)) return false;
      }
      return true;
    }).toList();

    switch (_sortOption) {
      case SchemeSortOption.recommended:
        break;
      case SchemeSortOption.nameAsc:
        filtered.sort((a, b) => a.title.compareTo(b.title));
      case SchemeSortOption.nameDesc:
        filtered.sort((a, b) => b.title.compareTo(a.title));
      case SchemeSortOption.fastest:
        filtered.sort((a, b) => a.estimatedWeeks.compareTo(b.estimatedWeeks));
      case SchemeSortOption.fewestSteps:
        filtered.sort((a, b) => a.applicationSteps.length.compareTo(b.applicationSteps.length));
    }
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bookmarks = context.watch<BookmarkProvider>();

    final category = widget.category;
    final allSchemes = SeedCatalogService.schemesInCategory(category.id);
    final availableModes = {for (final s in allSchemes) s.applicationMode}.toList()..sort();
    final availableTags = {for (final s in allSchemes) ...s.tags}.toList()..sort();
    final displayedSchemes = _filteredAndSorted(allSchemes);
    final hasActiveFilters = _query.isNotEmpty ||
        _selectedMode != null ||
        _selectedTag != null ||
        _sortOption != SchemeSortOption.recommended;

    return Scaffold(
      appBar: AppBar(
        title: Text(category.label),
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
          const SizedBox(height: 16),

          // In-category search input
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Filter ${category.label.toLowerCase()} schemes...',
              prefixIcon: Icon(Icons.search_rounded, color: colors.primary),
              suffixIcon: _query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear text',
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                      icon: const Icon(Icons.close_rounded),
                    ),
            ),
          ),
          const SizedBox(height: 12),

          // Filter chips (application mode + audience tags)
          if (availableModes.isNotEmpty || availableTags.isNotEmpty) ...[
            SizedBox(
              height: 46,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  FilterChip(
                    selected: _selectedMode == null && _selectedTag == null,
                    showCheckmark: false,
                    label: Text(
                      'All',
                      style: TextStyle(
                        color: (_selectedMode == null && _selectedTag == null)
                            ? colors.onPrimary
                            : colors.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    onSelected: (_) => setState(() {
                      _selectedMode = null;
                      _selectedTag = null;
                    }),
                  ),
                  const SizedBox(width: 8),
                  ...availableModes.map(
                    (mode) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        selected: _selectedMode == mode,
                        showCheckmark: false,
                        avatar: Icon(
                          mode == 'Online'
                              ? Icons.language_rounded
                              : mode == 'In-Person'
                                  ? Icons.apartment_rounded
                                  : Icons.sync_alt_rounded,
                          size: 16,
                          color: _selectedMode == mode ? colors.onPrimary : colors.primary,
                        ),
                        label: Text(
                          mode,
                          style: TextStyle(
                            color: _selectedMode == mode ? colors.onPrimary : colors.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        onSelected: (selected) => setState(
                          () => _selectedMode = selected ? mode : null,
                        ),
                      ),
                    ),
                  ),
                  ...availableTags.map(
                    (tag) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        selected: _selectedTag == tag,
                        showCheckmark: false,
                        label: Text(
                          tag,
                          style: TextStyle(
                            color: _selectedTag == tag ? colors.onPrimary : colors.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        onSelected: (selected) => setState(
                          () => _selectedTag = selected ? tag : null,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],

          // Results count + Sort dropdown
          Row(
            children: [
              Expanded(
                child: Text(
                  displayedSchemes.length == 1
                      ? '1 scheme found'
                      : '${displayedSchemes.length} schemes found',
                  style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              if (hasActiveFilters)
                TextButton(
                  onPressed: _clearFilters,
                  child: const Text('Reset'),
                ),
              PopupMenuButton<SchemeSortOption>(
                tooltip: 'Sort schemes',
                initialValue: _sortOption,
                onSelected: (option) => setState(() => _sortOption = option),
                itemBuilder: (context) => SchemeSortOption.values
                    .map(
                      (option) => PopupMenuItem(
                        value: option,
                        child: Row(
                          children: [
                            Icon(
                              option == _sortOption
                                  ? Icons.radio_button_checked_rounded
                                  : Icons.radio_button_off_rounded,
                              size: 18,
                              color: colors.primary,
                            ),
                            const SizedBox(width: 8),
                            Text(option.label),
                          ],
                        ),
                      ),
                    )
                    .toList(),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Theme.of(context).dividerColor),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.sort_rounded, size: 18, color: colors.primary),
                      const SizedBox(width: 6),
                      Text(
                        _sortOption.label,
                        style: textTheme.labelMedium?.copyWith(
                          color: colors.onSurface,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          if (displayedSchemes.isEmpty)
            EmptyStateView(
              icon: Icons.filter_alt_off_outlined,
              title: 'No matching schemes',
              subtitle: 'Try clearing a filter or searching with another keyword.',
              actionLabel: 'Reset filters',
              onAction: _clearFilters,
            )
          else
            ...displayedSchemes.map(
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
