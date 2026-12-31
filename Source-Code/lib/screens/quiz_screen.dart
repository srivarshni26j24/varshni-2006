import 'package:material_ui/material_ui.dart';

import '../models/quiz_models.dart';
import '../routes/app_routes.dart';
import '../services/quiz_data_service.dart';
import '../theme/app_colors.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  void _startQuiz(BuildContext context, QuizTopic topic) {
    Navigator.of(context).pushNamed(AppRoutes.quizSession, arguments: topic);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final allTopic = QuizDataService.allQuestionsTopic;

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'TEST YOUR KNOWLEDGE',
                            style: textTheme.labelSmall?.copyWith(
                              color: Colors.white70,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Practice with 4-option multiple choice questions & instant explanations.',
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
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => _startQuiz(context, allTopic),
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.primaryBlueDark,
                    ),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: Text('Start Full Quiz (${allTopic.questions.length} Questions)'),
                  ),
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
            'Choose a quiz topic',
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Each question has 4 choices, automatic scoring, and a clear explanation.',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          ...QuizDataService.topics.map(
            (topic) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _startQuiz(context, topic),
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
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: colors.primaryContainer.withValues(alpha: 0.75),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  '${topic.questions.length} QUESTIONS',
                                  style: textTheme.labelSmall?.copyWith(
                                    color: colors.primary,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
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
