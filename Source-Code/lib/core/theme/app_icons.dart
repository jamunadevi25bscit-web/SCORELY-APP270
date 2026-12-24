import 'package:material_ui/material_ui.dart';

import '../../data/models/score_entry_model.dart';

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
}
