import 'package:material_ui/material_ui.dart';

import '../../data/models/score_entry_model.dart';
import '../../data/models/traditional_game_model.dart';

/// Centralized rounded Material icon catalog for SCORELY.
abstract final class AppIcons {
  // Bottom navigation
  static const IconData dashboard = Icons.dashboard_rounded;
  static const IconData dashboardOutlined = Icons.dashboard_outlined;
  static const IconData subjects = Icons.menu_book_rounded;
  static const IconData subjectsOutlined = Icons.menu_book_outlined;
  static const IconData analytics = Icons.insights_rounded;
  static const IconData analyticsOutlined = Icons.insights_outlined;
  static const IconData settings = Icons.settings_rounded;
  static const IconData settingsOutlined = Icons.settings_outlined;

  // Academic & metric icons
  static const IconData score = Icons.percent_rounded;
  static const IconData gpa = Icons.school_rounded;
  static const IconData grade = Icons.workspace_premium_rounded;
  static const IconData assessment = Icons.assignment_rounded;
  static const IconData assessmentOutlined = Icons.assignment_outlined;
  static const IconData trendUp = Icons.trending_up_rounded;
  static const IconData trendDown = Icons.trending_down_rounded;
  static const IconData calendar = Icons.calendar_today_rounded;
  static const IconData notes = Icons.notes_rounded;

  // Traditional games & navigation helpers
  static const IconData explore = Icons.explore_rounded;
  static const IconData exploreOutlined = Icons.explore_outlined;
  static const IconData home = Icons.home_rounded;
  static const IconData homeOutlined = Icons.home_outlined;
  static const IconData menu = Icons.menu_rounded;
  static const IconData search = Icons.search_rounded;
  static const IconData close = Icons.close_rounded;
  static const IconData arrowBack = Icons.arrow_back_rounded;
  static const IconData arrowForward = Icons.arrow_forward_rounded;
  static const IconData checkCircle = Icons.check_circle_outline_rounded;
  static const IconData players = Icons.groups_rounded;
  static const IconData location = Icons.place_rounded;
  static const IconData boardGame = Icons.grid_view_rounded;
  static const IconData diceGame = Icons.casino_rounded;
  static const IconData outdoorGame = Icons.sports_kabaddi_rounded;
  static const IconData strategyGame = Icons.extension_rounded;
  static const IconData skillGame = Icons.adjust_rounded;
  static const IconData martialArtGame = Icons.sports_martial_arts_rounded;
  static const IconData gridView = Icons.grid_view_rounded;
  static const IconData listView = Icons.view_list_rounded;
  static const IconData historyEdu = Icons.auto_stories_rounded;
  static const IconData materials = Icons.inventory_2_outlined;
  static const IconData history = Icons.history_edu_rounded;
  static const IconData play = Icons.play_arrow_rounded;
  static const IconData howToPlay = Icons.menu_book_rounded;
  static const IconData trophy = Icons.emoji_events_rounded;
  static const IconData lightbulb = Icons.lightbulb_outline_rounded;
  static const IconData refresh = Icons.refresh_rounded;
  static const IconData check = Icons.check_rounded;
  static const IconData rules = Icons.gavel_rounded;
  static const IconData shield = Icons.verified_user_outlined;
  static const IconData expandAll = Icons.unfold_more_rounded;
  static const IconData collapseAll = Icons.unfold_less_rounded;
  static const IconData scoring = Icons.scoreboard_rounded;
  static const IconData calculate = Icons.calculate_outlined;
  static const IconData undo = Icons.undo_rounded;
  static const IconData remove = Icons.remove_rounded;
  static const IconData heritage = Icons.account_balance_rounded;
  static const IconData timeline = Icons.timeline_rounded;
  static const IconData festival = Icons.celebration_rounded;
  static const IconData craft = Icons.handyman_outlined;
  static const IconData shuffle = Icons.shuffle_rounded;
  static const IconData indoor = Icons.weekend_rounded;
  static const IconData outdoorEnv = Icons.wb_sunny_rounded;
  static const IconData favourite = Icons.favorite_rounded;
  static const IconData favouriteOutlined = Icons.favorite_border_rounded;
  static const IconData profile = Icons.person_rounded;
  static const IconData profileOutlined = Icons.person_outline_rounded;
  static const IconData quizOutlined = Icons.quiz_outlined;

  // Assessment categories
  static const IconData quiz = Icons.quiz_rounded;
  static const IconData exam = Icons.fact_check_rounded;
  static const IconData assignment = Icons.edit_note_rounded;
  static const IconData lab = Icons.science_rounded;
  static const IconData project = Icons.rocket_launch_rounded;

  // Actions & appearance
  static const IconData add = Icons.add_rounded;
  static const IconData edit = Icons.edit_rounded;
  static const IconData delete = Icons.delete_outline_rounded;
  static const IconData info = Icons.info_outline_rounded;
  static const IconData palette = Icons.palette_rounded;
  static const IconData themeSystem = Icons.brightness_auto_rounded;
  static const IconData themeLight = Icons.light_mode_rounded;
  static const IconData themeDark = Icons.dark_mode_rounded;

  /// Returns a semantic icon for the given [AssessmentType].
  static IconData forAssessmentType(AssessmentType type) {
    return switch (type) {
      AssessmentType.quiz => quiz,
      AssessmentType.exam => exam,
      AssessmentType.assignment => assignment,
      AssessmentType.lab => lab,
      AssessmentType.project => project,
    };
  }

  /// Returns a semantic icon for the given [GameCategory].
  static IconData forGameCategory(GameCategory category) {
    return switch (category) {
      GameCategory.board => boardGame,
      GameCategory.outdoor => outdoorGame,
      GameCategory.strategy => strategyGame,
      GameCategory.dice => diceGame,
      GameCategory.skill => skillGame,
      GameCategory.martialArt => martialArtGame,
    };
  }
}
