import 'package:material_ui/material_ui.dart';

class PracticalExample {
  const PracticalExample({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.personaName,
    required this.personaRole,
    required this.schemeTitle,
    required this.eligibilitySituation,
    required this.likelyQualifies,
    required this.eligibilityReason,
    required this.documentPreparation,
    required this.procedureDemo,
    required this.keyTakeaway,
    required this.icon,
    this.isFictional = true,
  });

  final String id;
  final String categoryId;
  final String title;
  final String personaName;
  final String personaRole;
  final String schemeTitle;
  final String eligibilitySituation;
  final bool likelyQualifies;
  final String eligibilityReason;
  final List<String> documentPreparation;
  final List<String> procedureDemo;
  final String keyTakeaway;
  final IconData icon;
  final bool isFictional;
}
