import 'package:material_ui/material_ui.dart';

class CategoryItem {
  const CategoryItem({
    required this.id,
    required this.label,
    required this.icon,
    required this.description,
    this.shortHint,
  });

  final String id;
  final String label;
  final IconData icon;
  final String description;
  final String? shortHint;
}
