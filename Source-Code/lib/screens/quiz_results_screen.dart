import 'package:material_ui/material_ui.dart';

import '../models/quiz_models.dart';
import '../services/app_localizations.dart';
import '../theme/app_colors.dart';

class QuizResultsArgs {
  const QuizResultsArgs({
    required this.topic,
    required this.selectedAnswers,
  });

  final QuizTopic topic;
  final List<int?> selectedAnswers;
}

class QuizResultsScreen extends StatelessWidget {
  const QuizResultsScreen({
    super.key,
    required this.topic,
    required this.selectedAnswers,
  });

  final QuizTopic topic;
  final List<int?> selectedAnswers;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = context.l10n;

    final total = topic.questions.length;
    var correctCount = 0;
    for (var i = 0; i < total; i++) {
      final picked = i < selectedAnswers.length ? selectedAnswers[i] : null;
      if (picked == topic.questions[i].correctIndex) {
        correctCount++;
      }
    }
    final incorrectCount = total - correctCount;
    final percentage = total == 0 ? 0 : ((correctCount / total) * 100).round();

    final String feedback = percentage >= 80
        ? 'Great job! You have a strong grasp of these government service concepts.'
        : percentage >= 50
            ? 'Good effort! Review the explanations below and try again anytime.'
            : 'Nice start! Check the explanations below and visit Learning Hub to review.';

    return Scaffold(
      appBar: AppBar(title: Text(l10n.titleQuizResults)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          // Score hero card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? const [Color(0xFF163D6E), Color(0xFF0E2A4D)]
                    : const [AppColors.primaryBlue, AppColors.primaryBlueDark],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.emoji_events_rounded, size: 38, color: Colors.white),
                ),
                const SizedBox(height: 12),
                Text(
                  topic.title,
                  textAlign: TextAlign.center,
                  style: textTheme.labelLarge?.copyWith(
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$percentage%',
                  style: textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontSize: 42,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$percentage% Score',
                  style: textTheme.titleSmall?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 10),
                Text(
                  feedback,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.92),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Total, Correct, Incorrect summary cards
          Row(
            children: [
              Expanded(
                child: _ResultStatCard(
                  label: l10n.totalQuestions,
                  value: '$total',
                  color: colors.primary,
                  icon: Icons.help_outline_rounded,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ResultStatCard(
                  label: l10n.correctLabel,
                  value: '$correctCount',
                  color: AppColors.successGreen,
                  icon: Icons.check_circle_outline_rounded,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ResultStatCard(
                  label: l10n.incorrectLabel,
                  value: '$incorrectCount',
                  color: colors.error,
                  icon: Icons.cancel_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Action buttons: Retake Quiz & Back to Learning
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => Navigator.of(context).pop('retake'),
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(l10n.retakeQuiz),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).pop('learning'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: colors.primary,
                    side: BorderSide(color: colors.primary, width: 1.4),
                  ),
                  icon: const Icon(Icons.menu_book_rounded),
                  label: Text(l10n.backToLearning),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Question-by-question explanations
          Text(
            'Review & explanations',
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Check every answer and read why it is right.',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          ...List.generate(total, (index) {
            final q = topic.questions[index];
            final picked = index < selectedAnswers.length ? selectedAnswers[index] : null;
            final isCorrect = picked == q.correctIndex;
            final accent = isCorrect ? AppColors.successGreen : colors.error;

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              isCorrect ? 'Q${index + 1} • Correct' : 'Q${index + 1} • Incorrect',
                              style: textTheme.labelSmall?.copyWith(color: accent, fontSize: 11),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: colors.primaryContainer.withValues(alpha: 0.75),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              q.difficulty.label,
                              style: textTheme.labelSmall?.copyWith(
                                color: colors.primary,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        q.question,
                        style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 8),
                      if (!isCorrect && picked != null && picked >= 0 && picked < q.options.length) ...[
                        Text(
                          'Your answer: ${q.options[picked]}',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.error,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                      ],
                      Text(
                        'Correct answer: ${q.options[q.correctIndex]}',
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.successGreen,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: colors.surfaceContainerHighest.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'Explanation: ${q.explanation}',
                          style: textTheme.bodySmall?.copyWith(color: colors.onSurface),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _ResultStatCard extends StatelessWidget {
  const _ResultStatCard({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  final String label;
  final String value;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 6),
            Text(
              value,
              style: textTheme.headlineSmall?.copyWith(color: color, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: textTheme.bodySmall?.copyWith(fontSize: 12),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
