import 'package:material_ui/material_ui.dart';

import '../models/quiz_models.dart';
import '../theme/app_colors.dart';

class QuizSessionScreen extends StatefulWidget {
  const QuizSessionScreen({super.key, required this.topic});

  final QuizTopic topic;

  @override
  State<QuizSessionScreen> createState() => _QuizSessionScreenState();
}

class _QuizSessionScreenState extends State<QuizSessionScreen> {
  static const List<String> _optionLabels = ['A', 'B', 'C', 'D'];

  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOptionIndex;
  bool _isCompleted = false;

  QuizQuestion get _currentQuestion => widget.topic.questions[_currentIndex];
  bool get _hasAnswered => _selectedOptionIndex != null;
  bool get _isLastQuestion => _currentIndex == widget.topic.questions.length - 1;

  void _selectOption(int index) {
    if (_hasAnswered) return;
    setState(() {
      _selectedOptionIndex = index;
      if (index == _currentQuestion.correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (!_hasAnswered) return;
    if (_isLastQuestion) {
      setState(() => _isCompleted = true);
      return;
    }
    setState(() {
      _currentIndex++;
      _selectedOptionIndex = null;
    });
  }

  void _retakeQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _selectedOptionIndex = null;
      _isCompleted = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.topic.questions.length;

    return Scaffold(
      appBar: AppBar(title: Text(widget.topic.title)),
      body: _isCompleted
          ? _QuizResultsView(
              topic: widget.topic,
              score: _score,
              total: total,
              onRetake: _retakeQuiz,
              onDone: () => Navigator.of(context).pop(),
            )
          : _buildQuestionView(context, total),
    );
  }

  Widget _buildQuestionView(BuildContext context, int total) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final question = _currentQuestion;
    final progress = (_currentIndex + (_hasAnswered ? 1 : 0)) / total;
    final isCorrect = _selectedOptionIndex == question.correctIndex;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Question ${_currentIndex + 1} of $total',
                    style: textTheme.labelLarge?.copyWith(color: colors.primary),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      'Score: $_score / $total',
                      style: textTheme.labelMedium?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: colors.surfaceContainerHighest,
                  color: colors.primary,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: colors.primaryContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          question.difficulty.label.toUpperCase(),
                          style: textTheme.labelSmall?.copyWith(
                            color: colors.primary,
                            fontSize: 11,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        question.question,
                        style: textTheme.titleLarge?.copyWith(height: 1.35),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ...List.generate(question.options.length, (index) {
                final isPicked = _selectedOptionIndex == index;
                final isAnswer = index == question.correctIndex;

                Color borderColor = Theme.of(context).dividerColor;
                Color fillColor = colors.surface;
                Color badgeColor = colors.primaryContainer;
                Color badgeTextColor = colors.primary;
                IconData? trailingIcon;

                if (_hasAnswered && isAnswer) {
                  borderColor = AppColors.successGreen;
                  fillColor = AppColors.successGreen.withValues(alpha: 0.09);
                  badgeColor = AppColors.successGreen;
                  badgeTextColor = Colors.white;
                  trailingIcon = Icons.check_circle_rounded;
                } else if (_hasAnswered && isPicked && !isAnswer) {
                  borderColor = colors.error;
                  fillColor = colors.errorContainer.withValues(alpha: 0.35);
                  badgeColor = colors.error;
                  badgeTextColor = Colors.white;
                  trailingIcon = Icons.cancel_rounded;
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: fillColor,
                    borderRadius: BorderRadius.circular(18),
                    child: InkWell(
                      onTap: _hasAnswered ? null : () => _selectOption(index),
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: borderColor,
                            width: (_hasAnswered && (isAnswer || isPicked)) ? 1.8 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: badgeColor,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                _optionLabels[index],
                                style: textTheme.labelLarge?.copyWith(color: badgeTextColor),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                question.options[index],
                                style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                              ),
                            ),
                            if (trailingIcon != null) ...[
                              const SizedBox(width: 8),
                              Icon(
                                trailingIcon,
                                color: isAnswer ? AppColors.successGreen : colors.error,
                                size: 22,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
              if (_hasAnswered) ...[
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: (isCorrect ? AppColors.successGreen : colors.primary)
                        .withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: (isCorrect ? AppColors.successGreen : colors.primary)
                          .withValues(alpha: 0.35),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            isCorrect ? Icons.check_circle_rounded : Icons.info_outline_rounded,
                            color: isCorrect ? AppColors.successGreen : colors.primary,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            isCorrect
                                ? 'Correct answer!'
                                : 'Correct answer: ${_optionLabels[question.correctIndex]}',
                            style: textTheme.titleSmall?.copyWith(
                              color: isCorrect ? AppColors.successGreen : colors.primary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        question.explanation,
                        style: textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        if (_hasAnswered)
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _nextQuestion,
                  icon: Text(_isLastQuestion ? 'See Results' : 'Next Question'),
                  label: Icon(
                    _isLastQuestion ? Icons.emoji_events_rounded : Icons.arrow_forward_rounded,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _QuizResultsView extends StatelessWidget {
  const _QuizResultsView({
    required this.topic,
    required this.score,
    required this.total,
    required this.onRetake,
    required this.onDone,
  });

  final QuizTopic topic;
  final int score;
  final int total;
  final VoidCallback onRetake;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final percentage = total == 0 ? 0 : ((score / total) * 100).round();

    final String feedback = percentage >= 80
        ? 'Great job! You have a strong grasp of these government service concepts.'
        : percentage >= 50
            ? 'Good effort! Review the Learning Hub for any tricky points and try again.'
            : 'Nice start! Read the Learning Hub lessons and retake the quiz whenever ready.';

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? const [Color(0xFF163D6E), Color(0xFF0E2A4D)]
                    : const [AppColors.primaryBlue, AppColors.primaryBlueDark],
              ),
              borderRadius: BorderRadius.circular(26),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.emoji_events_rounded, size: 42, color: Colors.white),
                ),
                const SizedBox(height: 16),
                Text(
                  'Quiz Complete!',
                  style: textTheme.headlineSmall?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 8),
                Text(
                  '$score / $total',
                  style: textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    '$percentage% Score',
                    style: textTheme.labelLarge?.copyWith(color: Colors.white),
                  ),
                ),
                const SizedBox(height: 14),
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
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onRetake,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retake Quiz'),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onDone,
              style: OutlinedButton.styleFrom(
                foregroundColor: colors.primary,
                side: BorderSide(color: colors.primary, width: 1.4),
              ),
              icon: const Icon(Icons.arrow_back_rounded),
              label: const Text('Back to Quiz Topics'),
            ),
          ),
        ],
      ),
    );
  }
}
