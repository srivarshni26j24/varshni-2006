import 'package:material_ui/material_ui.dart';

class LearningReferenceItem {
  const LearningReferenceItem({
    required this.term,
    required this.summary,
  });

  final String term;
  final String summary;
}

class LearningTopic {
  const LearningTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.readTime,
    required this.icon,
    required this.explanation,
    required this.exampleTitle,
    required this.exampleBody,
    required this.importantPoints,
    required this.referenceMaterials,
  });

  final String id;
  final String title;
  final String subtitle;
  final String badge;
  final String readTime;
  final IconData icon;
  final String explanation;
  final String exampleTitle;
  final String exampleBody;
  final List<String> importantPoints;
  final List<LearningReferenceItem> referenceMaterials;
}
