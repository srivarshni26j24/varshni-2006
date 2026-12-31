import 'package:material_ui/material_ui.dart';

enum QuizDifficulty {
  beginner('Beginner', 'Foundational concepts & everyday terms'),
  intermediate('Intermediate', 'Eligibility rules, documents & workflows'),
  advanced('Advanced', 'Edge cases, verification & portal safety');

  const QuizDifficulty(this.label, this.description);

  final String label;
  final String description;
}

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    this.difficulty = QuizDifficulty.beginner,
  });

  final String id;
  final String question;
 