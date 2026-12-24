/// Global application constants for SCORELY.
abstract final class AppConstants {
  static const String appName = 'SCORELY';
  static const String appTagline = 'Quiz, Academic Score & Grade Tracker';
  static const String appVersion = '1.0.0';

  // Local storage keys
  static const String storageThemeModeKey = 'scorely_theme_mode';
  static const String storageSubjectsKey = 'scorely_subjects';
  static const String storageScoresKey = 'scorely_score_entries';
  static const String storageGpaScaleKey = 'scorely_gpa_scale';

  // Default academic configuration
  static const double defaultGpaScale = 4.0;
  static const double defaultPassingPercentage = 60.0;
}
