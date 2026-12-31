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
  final String officialPortal;
  final bool isSampleData;
}
