/// Global application constants for SCORELY.
abstract final class AppConstants {
  static const String appName = 'SCORELY';
  static const String appTagline = 'Discover. Play. Preserve.';
  static const String appSubtitle = 'Traditional Indian Games & Heritage';
  static const String appVersion = '1.0.0';

  // Brand logo assets
  static const String logoAsset = 'assets/images/scorely_logo.png';
  static const String logoMarkAsset = 'assets/images/scorely_logo_mark.png';

  // Local storage keys
  static const String storageThemeModeKey = 'scorely_theme_mode';
  static const String storageSubjectsKey = 'scorely_subjects';
  static const String storageScoresKey = 'scorely_score_entries';
  static const String storageGpaScaleKey = 'scorely_gpa_scale';
  static const String storageRecentSearchesKey = 'scorely_recent_searches';
  static const String storageFavouriteGamesKey = 'scorely_favourite_games';
  static const String storageBestQuizScoreKey = 'scorely_best_quiz_score';
  static const String storageUserNameKey = 'scorely_user_name';
  static const String storageUserProfileKey = 'scorely_user_profile';
  static const String storageQuizHistoryKey = 'scorely_quiz_history';

  // Default academic configuration
  static const double defaultGpaScale = 4.0;
  static const double defaultPassingPercentage = 60.0;
}
