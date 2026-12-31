import 'package:material_ui/material_ui.dart';

import '../models/quiz_models.dart';
import '../routes/app_routes.dart';
import '../services/app_localizations.dart';
import '../services/quiz_data_service.dart';
import '../theme/app_colors.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  QuizDifficulty? _selectedDifficulty; // null = All Levels
  QuizTopic? _selectedTopic; // null = All Topics

  void _startSelectedQuiz() {
    final sessionTopic = QuizDataService.buildSessionTopic(
      selectedTopic: _selectedTopic,
      difficulty: _selectedDifficulty,
    );
    if (sessionTopic.questions.isEmpty) return;
    Navigator.of(context).pushNamed(AppRoutes.quizSession, arguments: sessionTopic);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = context.l10n;

    final previewSession = QuizDataService.buildSessionTopic(
      selectedTopic: _selectedTopic,
      difficulty: _selectedDifficulty,
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.titleKnowledgeQuiz)),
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
                            l10n.quizLevelsHeader,
                            style: textTheme.labelSmall?.copyWith(
                              color: Colors.white70,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            l10n.quizLevelsTitle,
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
                    onPressed: _startSelectedQuiz,
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.primaryBlueDark,
                    ),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: Text(
                      'Start Quiz (${previewSession.questions.length} Questions)',
                    ),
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
              title: Text(l10n.quizStudyFirst, style: textTheme.titleSmall),
              subtitle: Text(l10n.quizStudyFirstSub),
              trailing: Icon(Icons.arrow_forward_rounded, color: colors.primary),
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.learning),
            ),
          ),
          const SizedBox(height: 22),

          // Step 1: Select Difficulty Level
          Text(
            l10n.quizStep1,
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            _selectedDifficulty?.description ??
                'Practice across Beginner, Intermediate, and Advanced questions.',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                FilterChip(
                  selected: _selectedDifficulty == null,
                  showCheckmark: false,
                  label: Text(
                    l10n.quizAllLevels,
                    style: TextStyle(
                      color: _selectedDifficulty == null ? colors.onPrimary : colors.onSurface,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  onSelected: (_) => setState(() => _selectedDifficulty = null),
                ),
                const SizedBox(width: 8),
                ...QuizDifficulty.values.map((level) {
                  final selected = _selectedDifficulty == level;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      selected: selected,
                      showCheckmark: false,
                      label: Text(
                        l10n.difficultyLabel(level.label),
                        style: TextStyle(
                          color: selected ? colors.onPrimary : colors.onSurface,
                          fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                        ),
                      ),
                      onSelected: (_) => setState(() => _selectedDifficulty = level),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 22),

          // Step 2: Select Government Service Topic
          Text(
            l10n.quizStep2,
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.t('Tap a topic below, then press Start Quiz.', 'கீழே ஒரு தலைப்பைத் தேர்ந்தெடுத்து வினாடி வினாவைத் தொடங்கவும்.'),
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          _TopicSelectionCard(
            title: l10n.quizAllTopics,
            subtitle: l10n.t('Mix questions from every government service topic', 'அனைத்து அரசு சேவை தலைப்புகளிலிருந்தும் கேள்விகள்'),
            icon: Icons.grid_view_rounded,
            questionCount: QuizDataService.buildSessionTopic(
              selectedTopic: null,
              difficulty: _selectedDifficulty,
            ).questions.length,
            isSelected: _selectedTopic == null,
            onTap: () => setState(() => _selectedTopic = null),
          ),
          const SizedBox(height: 10),
          ...QuizDataService.topics.map(
            (topic) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _TopicSelectionCard(
                title: topic.title,
                subtitle: topic.subtitle,
                icon: topic.icon,
                questionCount: topic.questionsForDifficulty(_selectedDifficulty).length,
                isSelected: _selectedTopic?.id == topic.id,
                onTap: () => setState(() => _selectedTopic = topic),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopicSelectionCard extends StatelessWidget {
  const _TopicSelectionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.questionCount,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final int questionCount;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(
          color: isSelected ? colors.primary : Theme.of(context).dividerColor,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: isSelected ? colors.primary : colors.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  color: isSelected ? colors.onPrimary : colors.primary,
                  size: 25,
                ),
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
                        '$questionCount QUESTIONS',
                        style: textTheme.labelSmall?.copyWith(
                          color: colors.primary,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(title, style: textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(subtitle, style: textTheme.bodySmall),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                isSelected ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                color: isSelected ? colors.primary : colors.outline,
                size: 26,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
