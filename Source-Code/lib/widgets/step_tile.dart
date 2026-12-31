import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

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

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onToggle,
        borderRadius: BorderRadius.circular(14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          decoration: BoxDecoration(
            color: completed
                ? AppColors.successGreen.withValues(alpha: 0.08)
                : colors.surfaceContainerHighest.withValues(alpha: 0.45),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: completed
                  ? AppColors.successGreen.withValues(alpha: 0.45)
                  : colors.outline.withValues(alpha: 0.6),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: completed ? AppColors.successGreen : colors.primary,
                  shape: BoxShape.circle,
                ),
                child: completed
                    ? const Icon(Icons.check_rounded, size: 18, color: Colors.white)
                    : Text(
                        '$stepNumber',
                        style: textTheme.labelLarge?.copyWith(color: colors.onPrimary),
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    description,
                    style: textTheme.bodyMedium?.copyWith(
                      decoration: completed ? TextDecoration.lineThrough : null,
                      color: completed ? colors.onSurfaceVariant : colors.onSurface,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
