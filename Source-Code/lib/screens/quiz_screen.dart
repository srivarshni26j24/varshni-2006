import 'package:material_ui/material_ui.dart';

import '../routes/app_routes.dart';
import '../theme/app_colors.dart';

class _SampleQuizTopic {
  const _SampleQuizTopic({
    required this.title,
    required this.subtitle,
    required this.questionCount,
    required this.icon,
    required this.sampleQuestion,
    required this.options,
    required this.correctIndex,
    required this.tip,
  });

  final String title;
  final String subtitle;
  final int questionCount;
  final IconData icon;
  final String sampleQuestion;
  final List<String> options;
  final int correctIndex;
  final String tip;
}

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  static const List<_SampleQuizTopic> _topics = [
    _SampleQuizTopic(
      title: 'Scheme Basics',
      subtitle: 'Check eligibility & benefits concepts',
      questionCount: 3,
      icon: Icons.account_balance_rounded,
      sampleQuestion: 'What is the best first step before applying for any government scheme?',
      options: [
        'Check eligibility criteria and required documents',
        'Pay an agent before reading the rules',
        'Skip the acknowledgment number',
      ],
      correctIndex: 0,
      tip: 'Always verify eligibility and prepare matching documents first to avoid rejections.',
    ),
    _SampleQuizTopic(
      title: 'Document Readiness',
      subtitle: 'Avoid common spelling & proof mistakes',
      questionCount: 3,
      icon: Icons.folder_copy_outlined,
      sampleQuestion: 'Why should your name match across all uploaded certificates?',
      options: [
        'To make the file size smaller',
        'To prevent verification delays or rejection',
        'It is not needed for online forms',
      ],
      correctIndex: 1,
      tip: 'Consistent names, initials, and addresses speed up officer verification.',
    ),
    _SampleQuizTopic(
      title: 'Service Procedures',
      subtitle: 'Tracking numbers, fees & office tips',
      questionCount: 3,
      icon: Icons.format_list_numbered_rounded,
      sampleQuestion: 'What should you always save right after submitting an application?',
      options: [
        'Only a screenshot of the homepage',
        'Your application or acknowledgment number',
        'Nothing is needed after submitting',
      ],
      correctIndex: 1,
      tip: 'Keep the acknowledgment number safe so you can track approval status anytime.',
    ),
  ];

  void _openQuickQuestion(BuildContext context, _SampleQuizTopic topic) {
    int? selectedIndex;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final colors = Theme.of(context).colorScheme;
            final textTheme = Theme.of(context).textTheme;
            final answered = selectedIndex != null;
            final isCorrect = selectedIndex == topic.correctIndex;

            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${topic.title} • Quick Check',
                    style: textTheme.labelLarge?.copyWith(color: colors.primary),
                  ),
                  const SizedBox(height: 8),
                  Text(topic.sampleQuestion, style: textTheme.titleMedium),
                  const SizedBox(height: 16),
                  ...List.generate(topic.options.length, (index) {
                    final isPicked = selectedIndex == index;
                    final isAnswer = index == topic.correctIndex;
                    Color borderColor = colors.outline;
                    Color fillColor = colors.surface;

                    if (answered && isAnswer) {
                      borderColor = AppColors.successGreen;
                      fillColor = AppColors.successGreen.withValues(alpha: 0.1);
                    } else if (answered && isPicked && !isAnswer) {
                      borderColor = colors.error;
                      fillColor = colors.errorContainer.withValues(alpha: 0.45);
                    }

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: InkWell(
                        onTap: answered
                            ? null
                            : () => setModalState(() => selectedIndex = index),
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: fillColor,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: borderColor, width: isPicked || (answered && isAnswer) ? 1.6 : 1),
                          ),
                          child: Text(topic.options[index], style: textTheme.bodyMedium),
                        ),
                      ),
                    );
                  }),
                  if (answered) ...[
                    const SizedBox(height: 6),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: (isCorrect ? AppColors.successGreen : colors.primary)
                            .withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        isCorrect ? 'Correct! ${topic.tip}' : 'Good try! ${topic.tip}',
                        style: textTheme.bodySmall?.copyWith(color: colors.onSurface),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () => Navigator.of(sheetContext).pop(),
                        child: const Text('Done'),
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Knowledge Quiz')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? const [Color(0xFF163D6E), Color(0xFF0E2A4D)]
                    : const [AppColors.primaryBlue, AppColors.accentSky],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'LEARN & TEST YOURSELF',
                        style: textTheme.labelSmall?.copyWith(
                          color: Colors.white70,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Short quizzes make procedures easy to remember.',
                        style: textTheme.titleLarge?.copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.quiz_rounded, size: 32, color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.menu_book_rounded, color: colors.primary),
              ),
              title: Text('Study in Learning Hub first', style: textTheme.titleSmall),
              subtitle: const Text('Read topic explanations, examples & key points'),
              trailing: Icon(Icons.arrow_forward_rounded, color: colors.primary),
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.learning),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Choose a practice topic',
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Tap any card to try a quick knowledge check.',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          ..._topics.map(
            (topic) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _openQuickQuestion(context, topic),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: colors.primaryContainer,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(topic.icon, color: colors.primary, size: 25),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(topic.title, style: textTheme.titleMedium),
                              const SizedBox(height: 2),
                              Text(topic.subtitle, style: textTheme.bodySmall),
                            ],
                          ),
                        ),
                        Icon(Icons.play_arrow_rounded, color: colors.primary, size: 28),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
