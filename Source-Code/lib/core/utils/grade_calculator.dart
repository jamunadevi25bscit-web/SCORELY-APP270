/// Helper utilities for converting academic scores into grades and GPA.
abstract final class GradeCalculator {
  /// Computes percentage from [score] and [maxScore]. Returns 0 if [maxScore] <= 0.
  static double percentage(double score, double maxScore) {
    if (maxScore <= 0) return 0;
    return (score / maxScore) * 100;
  }

  /// Maps a percentage (0-100) to a standard letter grade.
  static String letterGrade(double percentage) {
    if (percentage >= 93) return 'A';
    if (percentage >= 90) return 'A-';
    if (percentage >= 87) return 'B+';
    if (percentage >= 83) return 'B';
    if (percentage >= 80) return 'B-';
    if (percentage >= 77) return 'C+';
    if (percentage >= 73) return 'C';
    if (percentage >= 70) return 'C-';
    if (percentage >= 67) return 'D+';
    if (percentage >= 60) return 'D';
    return 'F';
  }

  /// Maps a percentage (0-100) to a 4.0-scale GPA point value.
  static double gradePoints(double percentage, {double scale = 4.0}) {
    final base4 = switch (letterGrade(percentage)) {
      'A' => 4.0,
      'A-' => 3.7,
      'B+' => 3.3,
      'B' => 3.0,
      'B-' => 2.7,
      'C+' => 2.3,
      'C' => 2.0,
      'C-' => 1.7,
      'D+' => 1.3,
      'D' => 1.0,
      _ => 0.0,
    };
    return (base4 / 4.0) * scale;
  }
}
