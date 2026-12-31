import 'package:material_ui/material_ui.dart';

class GuidanceStage {
  const GuidanceStage({
    required this.stageNumber,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.tip,
    required this.checklist,
    required this.icon,
    this.actionLabel,
    this.actionRoute,
  });

  final int stageNumber;
  final String title;
  final String subtitle;
  final String description;
  final String tip;
  final List<String> checklist;
  final IconData icon;
  final String? actionLabel;
  final String? actionRoute;
}
