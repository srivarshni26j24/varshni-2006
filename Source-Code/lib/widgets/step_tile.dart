import 'package:material_ui/material_ui.dart';

class StepTile extends StatelessWidget {
  const StepTile({
    super.key,
    required this.stepNumber,
    required this.description,
    required this.completed,
    required this.onToggle,
  });

  final int stepNumber;
  final String description;
  final bool completed;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onToggle,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: completed ? colors.primary : colors.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: completed
                  ? Icon(Icons.check, size: 16, color: colors.onPrimary)
                  : Text(
                      '$stepNumber',
                      style: textTheme.labelMedium?.copyWith(
                        color: colors.onPrimaryContainer,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                description,
                style: textTheme.bodyMedium?.copyWith(
                  decoration: completed ? TextDecoration.lineThrough : null,
                  color: completed ? colors.onSurfaceVariant : colors.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
