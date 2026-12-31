class EligibilityExample {
  const EligibilityExample({
    required this.scenario,
    required this.likelyQualifies,
    required this.reason,
  });

  final String scenario;
  final bool likelyQualifies;
  final String reason;
}

class EligibilityDetails {
  const EligibilityDetails({
    required this.ageRequirement,
    required this.incomeCriteria,
    required this.occupation,
    required this.location,
    required this.otherConditions,
    required this.examples,
  });

  final String ageRequirement;
  final String incomeCriteria;
  final String occupation;
  final String location;
  final String otherConditions;
  final List<EligibilityExample> examples;
}
