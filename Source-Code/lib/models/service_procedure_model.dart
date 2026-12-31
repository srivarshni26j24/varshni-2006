enum ServiceMode {
  online,
  offline,
  hybrid;

  String get label => switch (this) {
        ServiceMode.online => 'Online',
        ServiceMode.offline => 'In-Person',
        ServiceMode.hybrid => 'Online / Office',
      };
}

class ServiceProcedure {
  const ServiceProcedure({
    required this.id,
    required this.title,
    required this.agency,
    required this.categoryId,
    required this.summary,
    required this.mode,
    required this.feeSummary,
    required this.estimatedTime,
    required this.requiredDocuments,
    required this.steps,
    this.officeNote = '',
    this.isSampleData = true,
  });

  final String id;
  final String title;
  final String agency;
  final String categoryId;
  final String summary;
  final ServiceMode mode;
  final String feeSummary;
  final String estimatedTime;
  final List<String> requiredDocuments;
  final List<String> steps;
  final String officeNote;
  final bool isSampleData;
}
