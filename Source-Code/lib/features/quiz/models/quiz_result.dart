import 'package:equatable/equatable.dart';

import 'quiz_questions.dart';

/// Calculated summary of a completed Traditional Games Quiz attempt.
class QuizResult extends Equatable {
  const QuizResult({
    required this.questions,
    required this.selectedAnswers,
    required this.marksPerQuestion,
    required this.correctCount,
    required this.wrongCount,
    required this.unansweredCount,
    required this.marksObtained,
    required this.totalMarks,
    required this.isNewBest,
    required this.bestMarks,
  });

  final List<QuizQuestion> questions;
  final Map<int, int> selectedAnswers;
  final int marksPerQuestion;
  final int correctCount;
  final int wrongCount;
  final int unansweredCount;
  final int marksObtained;
  final int totalMarks;
  final bool isNewBest;
  final int bestMarks;

  int get totalQuestions => questions.length;

  double get percentage =>
      totalMarks > 0 ? (marksObtained / totalMarks) * 100 : 0.0;

  bool get passed => percentage >= 50.0;

  String get grade {
    final pct = percentage;
    if (pct >= 90) return 'A+';
    if (pct >= 80) return 'A';
    if (pct >= 70) return 'B';
    if (pct >= 50) return 'C';
    return 'D';
  }

  String get finalVerdict {
    final pct = percentage;
    if (pct >= 90) return 'Heritage Champion';
    if (pct >= 70) return 'Cultural Scholar';
    if (pct >= 50) return 'Passed — Rising Explorer';
    return 'Needs Practice — Try Again';
  }

  String get summaryMessage {
    final pct = percentage;
    if (pct >= 90) {
      return 'Outstanding mastery of traditional Indian games and heritage!';
    }
    if (pct >= 70) {
      return 'Great job! You know your Indian games, rules, and stories well.';
    }
    if (pct >= 50) {
      return 'Well done! Review the correct answers below to boost your score.';
    }
    return 'Good start! Explore the game guides and restart to beat your mark.';
  }

  /// Automatically calculates counts, total marks, and result metadata
  /// from [questions] and the user's [selectedAnswers] map.
  factory QuizResult.fromAnswers({
    required List<QuizQuestion> questions,
    required Map<int, int> selectedAnswers,
    int marksPerQuestion = 1,
    bool isNewBest = false,
    int previousBestMarks = 0,
  }) {
    var correct = 0;
    var wrong = 0;
    var unanswered = 0;

    for (var i = 0; i < questions.length; i++) {
      final selected = selectedAnswers[i];
      if (selected == null) {
        unanswered += 1;
      } else if (selected == questions[i].correctIndex) {
        correct += 1;
      } else {
        wrong += 1;
      }
    }

    final obtained = correct * marksPerQuestion;
    final total = questions.length * marksPerQuestion;
    final best = obtained > previousBestMarks ? obtained : previousBestMarks;

    return QuizResult(
      questions: List<QuizQuestion>.unmodifiable(questions),
      selectedAnswers: Map<int, int>.unmodifiable(selectedAnswers),
      marksPerQuestion: marksPerQuestion,
      correctCount: correct,
      wrongCount: wrong,
      unansweredCount: unanswered,
      marksObtained: obtained,
      totalMarks: total,
      isNewBest: isNewBest,
      bestMarks: best,
    );
  }

  @override
  List<Object?> get props => [
        questions,
        selectedAnswers,
        marksPerQuestion,
        correctCount,
        wrongCount,
        unansweredCount,
        marksObtained,
        totalMarks,
        isNewBest,
        bestMarks,
      ];
}
