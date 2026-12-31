import 'package:material_ui/material_ui.dart';

import '../models/category_item.dart';

class CategoryChipBar extends StatelessWidget {
  const CategoryChipBar({
    super.key,
    required this.categories,
    required this.selectedId,
    required this.onSelected,
  });

  final List<CategoryItem> categories;
  final String selectedId;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category.id == selectedId;
          return FilterChip(
            selected: isSelected,
            showCheckmark: false,
            avatar: Icon(category.icon, size: 18),
            label: Text(category.label),
            onSelected: (_) => onSelected(category.id),
          );
        },
      ),
    );
  }
}
