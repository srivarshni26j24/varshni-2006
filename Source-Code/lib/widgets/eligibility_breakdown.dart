import 'package:material_ui/material_ui.dart';

import '../models/eligibility_info.dart';
import '../theme/app_colors.dart';

/// Displays structured eligibility criteria (age, income, occupation, location,
/// other conditions) plus plain-language qualification examples.
class EligibilityBreakdown extends StatelessWidget {
  const EligibilityBreakdown({
    super.key,
    required this.details,
    this.showExamples = true,
  });

  final EligibilityDetails details;
  final bool showExamples;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _CriteriaRow(
          icon: Icons.cake_outlined,
          label: 'Age requirement',
          value: details.ageRequirement,
        ),
        const SizedBox(height: 10),
        _CriteriaRow(
          icon: Icons.account_balance_wallet_outlined,
          label: 'Income criteria',
          value: details.incomeCriteria,
        ),
        const SizedBox(height: 10),
        _CriteriaRow(
          icon: Icons.work_outline_rounded,
          label: 'Occupation',
          value: details.occupation,
        ),
        const SizedBox(height: 10),
        _CriteriaRow(
          icon: Icons.location_on_outlined,
          label: 'Location',
          value: details.location,
        ),
        const SizedBox(height: 10),
        _CriteriaRow(
          icon: Icons.rule_rounded,
          label: 'Other conditions',
          value: details.otherConditions,
        ),
        if (showExamples && details.examples.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(
            'Simple examples — who may qualify?',
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          ...details.examples.map(
            (example) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _ExampleCard(example: example),
            ),
          ),
        ],
      ],
    );
  }
}

class _CriteriaRow extends StatelessWidget {
  const _CriteriaRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.outline.withValues(alpha: 0.55)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: colors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: textTheme.labelMedium?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(value, style: textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ExampleCard extends StatelessWidget {
  const _ExampleCard({required this.example});

  final EligibilityExample example;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final accent = example.likelyQualifies ? AppColors.successGreen : colors.error;
    final badgeText = example.likelyQualifies ? 'May qualify' : 'Usually does not qualify';

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accent.withValues(alpha: 0.35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            example.likelyQualifies
                ? Icons.check_circle_rounded
                : Icons.cancel_outlined,
            color: accent,
            size: 21,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    badgeText,
                    style: textTheme.labelSmall?.copyWith(color: accent, fontSize: 11),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  example.scenario,
                  style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 3),
                Text(
                  example.reason,
                  style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
