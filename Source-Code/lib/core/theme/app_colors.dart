import 'package:material_ui/material_ui.dart';

/// Semantic color palette for SCORELY.
abstract final class AppColors {
  static const Color seed = Color(0xFF4F46E5); // Indigo
  static const Color secondary = Color(0xFF0EA5E9); // Sky Blue
  static const Color tertiary = Color(0xFF10B981); // Emerald

  // Grade indicator colors
  static const Color gradeA = Color(0xFF10B981);
  static const Color gradeB = Color(0xFF3B82F6);
  static const Color gradeC = Color(0xFFF59E0B);
  static const Color gradeD = Color(0xFFF97316);
  static const Color gradeF = Color(0xFFEF4444);

  /// Returns a semantic color representing the given percentage score.
  static Color forPercentage(double percentage) {
    if (percentage >= 90) return gradeA;
    if (percentage >= 80) return gradeB;
    if (percentage >= 70) return gradeC;
    if (percentage >= 60) return gradeD;
    return gradeF;
  }
}
