enum SchemeSortOption {
  recommended('Recommended'),
  nameAsc('Name (A–Z)'),
  nameDesc('Name (Z–A)'),
  fastest('Fastest approval'),
  fewestSteps('Fewest steps');

  const SchemeSortOption(this.label);
  final String label;
}

class OfficialLink {
  const OfficialLink({
    required this.label,
    required this.url,
    this.note,
  });

  final String label;
  final String url;
  final String? note;
}

class GovernmentScheme {
  const GovernmentScheme({
    required this.id,
    required this.title,
    required this.department,
    required this.categoryId,
    required this.summary,
    required this.benefitHighlight,
    required this.eligibility,
    required this.requiredDocuments,
    required this.applicationSteps,
    required this.estimatedTimeline,
    this.overview,
    this.purpose,
    this.benefits = const [],
    this.officialLinks = const [],
    this.eligibilitySummary,
    this.applicationMode = 'Online / Office',
    this.estimatedWeeks = 4,
    this.tags = const [],
    this.officialPortal = '',
    this.isSampleData = true,
  });

  final String id;
  final String title;
  final String department;
  final String categoryId;
  final String summary;
  final String benefitHighlight;
  final List<String> eligibility;
  final List<String> requiredDocuments;
  final List<String> applicationSteps;
  final String estimatedTimeline;
  final String? overview;
  final String? purpose;
  final List<String> benefits;
  final List<OfficialLink> officialLinks;
  final String? eligibilitySummary;
  final String applicationMode;
  final int estimatedWeeks;
  final List<String> tags;
  final String officialPortal;
  final bool isSampleData;

  String get shortEligibility =>
      eligibilitySummary ?? (eligibility.isNotEmpty ? eligibility.first : 'See eligibility details');

  String get resolvedOverview => overview ?? summary;

  String get resolvedPurpose =>
      purpose ?? 'Designed to make essential public support easier and clearer to access.';

  List<String> get resolvedBenefits =>
      benefits.isNotEmpty ? benefits : [benefitHighlight];

  List<OfficialLink> get resolvedOfficialLinks {
    if (officialLinks.isNotEmpty) return officialLinks;
    if (officialPortal.isNotEmpty) {
      return [
        OfficialLink(
          label: 'Official portal',
          url: officialPortal,
          note: 'Check the latest rules, deadlines, and forms here.',
        ),
      ];
    }
    return const [];
  }
}
