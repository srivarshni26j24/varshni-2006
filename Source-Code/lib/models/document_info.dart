import 'package:material_ui/material_ui.dart';

class DocumentGuideItem {
  const DocumentGuideItem({
    required this.name,
    required this.whyNeeded,
    required this.whereToGet,
    required this.howToPrepare,
    this.icon = Icons.description_outlined,
  });

  final String name;
  final String whyNeeded;
  final String whereToGet;
  final String howToPrepare;
  final IconData icon;
}
