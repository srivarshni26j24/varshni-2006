import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/eligibility_info.dart';
import '../models/guidance_step.dart';
import '../models/scheme_model.dart';
import '../models/service_procedure_model.dart';
import '../providers/bookmark_provider.dart';
import '../routes/app_routes.dart';
import '../services/app_localizations.dart';
import '../services/eligibility_data_service.dart';
import '../services/guidance_data_service.dart';
import '../services/seed_catalog_service.dart';
import '../utils/validators.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/scheme_card.dart';
import '../widgets/service_card.dart';

enum SearchScope {
  all('All'),
  schemes('Schemes'),
  services('Services'),
  eligibility('Eligibility'),
  procedures('Procedures');

  const SearchScope(this.label);
  final String label;
}

class _EligibilityMatch {
  const _EligibilityMatch({
    required this.scheme,
    required this.details,
  });

  final GovernmentScheme scheme;
  final EligibilityDetails details;
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';
  SearchScope _scope = SearchScope.all;

  static const List<String> _suggestedKeywords = [
    'scholarship',
    'income',
    'farmer',
    'health',
    'address',
    'senior',
    'offline',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _applyKeyword(String keyword) {
    _controller.text = keyword;
    _controller.selection = TextSelection.fromPosition(
      TextPosition(offset: keyword.length),
    );
    setState(() => _query = keyword);
  }

  void _clearSearch() {
    _controller.clear();
    setState(() {
      _query = '';
      _scope = SearchScope.all;
    });
  }

  List<GovernmentScheme> _searchSchemes(String normalized) {
    return SeedCatalogService.schemes.where((s) {
      if (normalized.isEmpty) return true;
      final haystack = [
        s.title,
        s.department,
        s.summary,
        s.resolvedOverview,
        s.resolvedPurpose,
        s.benefitHighlight,
        ...s.resolvedBenefits,
        ...s.tags,
        ...s.requiredDocuments,
        ...s.applicationSteps,
      ].join(' ').toLowerCase();
      return haystack.contains(normalized);
    }).toList();
  }

  List<ServiceProcedure> _searchServices(String normalized) {
    return SeedCatalogService.services.where((s) {
      if (normalized.isEmpty) return true;
      final haystack = [
        s.title,
        s.agency,
        s.summary,
        s.mode.label,
        s.feeSummary,
        s.officeNote,
        ...s.requiredDocuments,
        ...s.steps,
      ].join(' ').toLowerCase();
      return haystack.contains(normalized);
    }).toList();
  }

  List<_EligibilityMatch> _searchEligibility(String normalized) {
    final matches = <_EligibilityMatch>[];
    for (final scheme in SeedCatalogService.schemes) {
      final details = EligibilityDataService.forSchemeId(scheme.id);
      if (normalized.isEmpty) {
        matches.add(_EligibilityMatch(scheme: scheme, details: details));
        continue;
      }
      final haystack = [
        scheme.title,
        scheme.shortEligibility,
        ...scheme.eligibility,
        details.ageRequirement,
        details.incomeCriteria,
        details.occupation,
        details.location,
        details.otherConditions,
        ...details.examples.map((e) => '${e.scenario} ${e.reason}'),
      ].join(' ').toLowerCase();
      if (haystack.contains(normalized)) {
        matches.add(_EligibilityMatch(scheme: scheme, details: details));
      }
    }
    return matches;
  }

  List<GuidanceStage> _searchProcedureStages(String normalized) {
    return GuidanceDataService.stages.where((stage) {
      if (normalized.isEmpty) return true;
      final haystack = [
        stage.title,
        stage.subtitle,
        stage.description,
        stage.tip,
        ...stage.checklist,
      ].join(' ').toLowerCase();
      return haystack.contains(normalized);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final normalized = Validators.normalizeQuery(_query);
    final bookmarks = context.watch<BookmarkProvider>();
    final l10n = context.l10n;

    final showSchemes = _scope == SearchScope.all || _scope == SearchScope.schemes;
    final showServices = _scope == SearchScope.all || _scope == SearchScope.services;
    final showEligibility = _scope == SearchScope.all || _scope == SearchScope.eligibility;
    final showProcedures = _scope == SearchScope.all || _scope == SearchScope.procedures;

    final matchedSchemes = showSchemes ? _searchSchemes(normalized) : const <GovernmentScheme>[];
    final matchedServices = showServices ? _searchServices(normalized) : const <ServiceProcedure>[];
    final matchedEligibility =
        showEligibility ? _searchEligibility(normalized) : const <_EligibilityMatch>[];
    final matchedProcedures =
        showProcedures ? _searchProcedureStages(normalized) : const <GuidanceStage>[];

    final totalCount = matchedSchemes.length +
        matchedServices.length +
        matchedEligibility.length +
        matchedProcedures.length;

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
              hintText: l10n.searchHint,
              prefixIcon: Icon(Icons.search_rounded, color: colors.primary),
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
      body: Column(
        children: [
          const SizedBox(height: 6),
          SizedBox(
            height: 46,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: SearchScope.values.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final scope = SearchScope.values[index];
                final selected = _scope == scope;
                final scopeLabel = switch (scope) {
                  SearchScope.all => l10n.scopeAll,
                  SearchScope.schemes => l10n.scopeSchemes,
                  SearchScope.services => l10n.scopeServices,
                  SearchScope.eligibility => l10n.scopeEligibility,
                  SearchScope.procedures => l10n.scopeProcedures,
                };
                return FilterChip(
                  selected: selected,
                  showCheckmark: false,
                  label: Text(
                    scopeLabel,
                    style: TextStyle(
                      color: selected ? colors.onPrimary : colors.onSurface,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                    ),
                  ),
                  onSelected: (_) => setState(() => _scope = scope),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: totalCount == 0
                ? EmptyStateView(
                    icon: Icons.search_off_rounded,
                    title: 'No matching results',
                    subtitle:
                        'Try a keyword like "scholarship", "income", "farmer", or "address".',
                    actionLabel: 'Reset search',
                    onAction: _clearSearch,
                  )
                : ListView(
                    key: ValueKey(_scope),
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                    children: [
                      if (normalized.isEmpty) ...[
                        Text(
                          l10n.popularKeywords,
                          style: textTheme.labelLarge?.copyWith(color: colors.primary),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: _suggestedKeywords
                              .map(
                                (kw) => ActionChip(
                                  avatar: Icon(Icons.search_rounded, size: 16, color: colors.primary),
                                  label: Text(kw),
                                  onPressed: () => _applyKeyword(kw),
                                ),
                              )
                              .toList(),
                        ),
                        const SizedBox(height: 16),
                      ] else ...[
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Text(
                            '$totalCount matching results for "$_query"',
                            style: textTheme.bodySmall,
                          ),
                        ),
                      ],
                      if (matchedSchemes.isNotEmpty) ...[
                        _SectionHeader(
                          title: 'Government Schemes (${matchedSchemes.length})',
                          icon: Icons.account_balance_outlined,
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
                        _SectionHeader(
                          title: 'Services & Procedures (${matchedServices.length})',
                          icon: Icons.assignment_outlined,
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
                      if (matchedEligibility.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        _SectionHeader(
                          title: 'Eligibility Rules (${matchedEligibility.length})',
                          icon: Icons.checklist_rounded,
                        ),
                        const SizedBox(height: 10),
                        ...matchedEligibility.map(
                          (match) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Card(
                              clipBehavior: Clip.antiAlias,
                              child: InkWell(
                                onTap: () => Navigator.of(context).pushNamed(
                                  AppRoutes.schemeDetail,
                                  arguments: match.scheme,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(14),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        match.scheme.title,
                                        style: textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        'Age: ${match.details.ageRequirement}',
                                        style: textTheme.bodySmall,
                                      ),
                                      Text(
                                        'Income: ${match.details.incomeCriteria}',
                                        style: textTheme.bodySmall,
                                      ),
                                      Text(
                                        'Occupation: ${match.details.occupation}',
                                        style: textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                      if (matchedProcedures.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        _SectionHeader(
                          title: 'Application Guidance (${matchedProcedures.length})',
                          icon: Icons.route_rounded,
                        ),
                        const SizedBox(height: 10),
                        ...matchedProcedures.map(
                          (stage) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Card(
                              clipBehavior: Clip.antiAlias,
                              child: ListTile(
                                leading: Container(
                                  width: 38,
                                  height: 38,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: colors.primaryContainer,
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                  child: Text(
                                    '${stage.stageNumber}',
                                    style: textTheme.titleSmall?.copyWith(color: colors.primary),
                                  ),
                                ),
                                title: Text(stage.title, style: textTheme.titleSmall),
                                subtitle: Text(stage.subtitle, style: textTheme.bodySmall),
                                trailing: Icon(Icons.chevron_right_rounded, color: colors.primary),
                                onTap: () => Navigator.of(context).pushNamed(AppRoutes.guidance),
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

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.icon,
  });

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Icon(icon, size: 20, color: colors.primary),
        const SizedBox(width: 8),
        Text(
          title,
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
      ],
    );
  }
}
