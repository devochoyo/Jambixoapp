// lib/models/exam_state.dart
import 'question.dart';

class ExamSession {
  final String subjectName;
  final List<Question> questions;

  ExamSession({required this.subjectName, required this.questions});
}

class ExamState {
  final List<ExamSession> selectedSessions;
  ExamState({required this.selectedSessions});

  double get finalScore {
    int correct = 0;
    for (var session in selectedSessions) {
      for (var q in session.questions) {
        if (q.selectedOptionIndex == q.correctAnswerIndex) correct++;
      }
    }
    return correct * 2.5;
  }
}
