// lib/models/question.dart
class Question {
  final String questionText;
  final List<String> options;
  final int correctAnswerIndex;
  final String? explanation;
  final bool isCalculative;
  int? selectedOptionIndex;

  Question({
    required this.questionText,
    required this.options,
    required this.correctAnswerIndex,
    this.explanation,
    this.isCalculative = false,
    this.selectedOptionIndex,
  });

  void reset() {
    selectedOptionIndex = null;
  }
}
