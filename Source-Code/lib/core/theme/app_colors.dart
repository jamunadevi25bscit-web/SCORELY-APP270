import 'package:material_ui/material_ui.dart';

/// Core orange, green, cream, and brown color palette for SCORELY.
abstract final class AppColors {
  // Brand Orange (primary)
  static const Color orange = Color(0xFFC85A17); // Rich harvest orange
  static const Color orangeBright = Color(0xFFF49342); // Vibrant tangerine
  static const Color orangeSoft = Color(0xFFFDE2C8); // Soft peach cream
  static const Color orangeDark = Color(0xFFF59B4C); // Dark-mode warm orange
  static const Color orangeDeep = Color(0xFF6A320C); // Dark container orange

  // Brand Green (secondary / success)
  static const Color green = Color(0xFF2D7347); // Forest sage green
  static const Color greenSoft = Color(0xFFD7EFE0); // Soft mint cream
  static const Color greenDark = Color(0xFF73C991); // Dark-mode leaf green
  static const Color greenDeep = Color(0xFF1F5435); // Dark container green

  // Neutral Cream (light surfaces & dark-mode ink)
  static const Color cream = Color(0xFFFAF3E3); // Primary cream canvas
  static const Color creamCard = Color(0xFFFFFDF8); // Elevated ivory card
  static const Color creamLow = Color(0xFFF6EDDB);
  static const Color creamContainer = Color(0xFFF0E4CC);
  static const Color creamHigh = Color(0xFFE8D9BC);
  static const Color creamHighest = Color(0xFFDFCCA9);
  static const Color creamBorder = Color(0xFFDFCEB6);

  // Neutral Brown (tertiary, typography, dark-mode surfaces)
  static const Color brown = Color(0xFF6E4730); // Cocoa brown
  static const Color brownEspresso = Color(0xFF3A2418); // Light-mode primary ink
  static const Color brownMocha = Color(0xFF6B4F3E); // Light-mode muted ink
  static const Color brownLatte = Color(0xFFE9D8C9); // Soft latte container
  static const Color brownCinnamon = Color(0xFF9A7D65); // Light outline
  static const Color brownCaramel = Color(0xFFD4A982); // Dark-mode tertiary
  static const Color brownNight = Color(0xFF1D130E); // Dark-mode canvas
  static const Color brownNightLowest = Color(0xFF150D09);
  static const Color brownNightLow = Color(0xFF251912);
  static const Color brownNightCard = Color(0xFF2E2018);
  static const Color brownNightHigh = Color(0xFF39281E);
  static const Color brownNightHighest = Color(0xFF463226);
  static const Color brownNightBorder = Color(0xFF4E392C);
  static const Color brownTextLight = Color(0xFFF7EEDF); // Dark-mode primary ink
  static const Color brownTextMuted = Color(0xFFD2BFA9); // Dark-mode muted ink

  // Semantic / error colors tuned to the warm earth palette
  static const Color errorLight = Color(0xFFB83B28); // Terracotta red
  static const Color errorContainerLight = Color(0xFFFADAD4);
  static const Color errorDark = Color(0xFFF08A75);
  static const Color errorContainerDark = Color(0xFF662317);

  // Grade indicator colors harmonized with green / orange / brown
  static const Color gradeA = Color(0xFF2D7347); // Forest green
  static const Color gradeB = Color(0xFF4F8A4B); // Olive leaf green
  static const Color gradeC = Color(0xFFD98218); // Warm amber orange
  static const Color gradeD = Color(0xFFC85A17); // Burnt orange
  static const Color gradeF = Color(0xFFB83B28); // Terracotta red

  /// Returns a semantic color representing the given percentage score.
  static Color forPercentage(double percentage) {
    if (percentage >= 90) return gradeA;
    if (percentage >= 80) return gradeB;
    if (percentage >= 70) return gradeC;
    if (percentage >= 60) return gradeD;
    return gradeF;
  }
}

/// Custom [ThemeExtension] exposing SCORELY's semantic brand color tokens.
@immutable
class ScorelyColorTokens extends ThemeExtension<ScorelyColorTokens> {
  const ScorelyColorTokens({
    required this.orangeAccent,
    required this.greenAccent,
    required this.creamSurface,
    required this.brownInk,
    required this.gradeA,
    required this.gradeB,
    required this.gradeC,
    required this.gradeD,
    required this.gradeF,
  });

  final Color orangeAccent;
  final Color greenAccent;
  final Color creamSurface;
  final Color brownInk;
  final Color gradeA;
  final Color gradeB;
  final Color gradeC;
  final Color gradeD;
  final Color gradeF;

  static const ScorelyColorTokens light = ScorelyColorTokens(
    orangeAccent: AppColors.orange,
    greenAccent: AppColors.green,
    creamSurface: AppColors.cream,
    brownInk: AppColors.brownEspresso,
    gradeA: AppColors.gradeA,
    gradeB: AppColors.gradeB,
    gradeC: AppColors.gradeC,
    gradeD: AppColors.gradeD,
    gradeF: AppColors.gradeF,
  );

  static const ScorelyColorTokens dark = ScorelyColorTokens(
    orangeAccent: AppColors.orangeDark,
    greenAccent: AppColors.greenDark,
    creamSurface: AppColors.brownTextLight,
    brownInk: AppColors.brownNight,
    gradeA: Color(0xFF73C991),
    gradeB: Color(0xFF9AC97D),
    gradeC: Color(0xFFF5B658),
    gradeD: Color(0xFFF59B4C),
    gradeF: Color(0xFFF08A75),
  );

  @override
  ScorelyColorTokens copyWith({
    Color? orangeAccent,
    Color? greenAccent,
    Color? creamSurface,
    Color? brownInk,
    Color? gradeA,
    Color? gradeB,
    Color? gradeC,
    Color? gradeD,
    Color? gradeF,
  }) {
    return ScorelyColorTokens(
      orangeAccent: orangeAccent ?? this.orangeAccent,
      greenAccent: greenAccent ?? this.greenAccent,
      creamSurface: creamSurface ?? this.creamSurface,
      brownInk: brownInk ?? this.brownInk,
      gradeA: gradeA ?? this.gradeA,
      gradeB: gradeB ?? this.gradeB,
      gradeC: gradeC ?? this.gradeC,
      gradeD: gradeD ?? this.gradeD,
      gradeF: gradeF ?? this.gradeF,
    );
  }

  @override
  ScorelyColorTokens lerp(ThemeExtension<ScorelyColorTokens>? other, double t) {
    if (other is! ScorelyColorTokens) return this;
    return ScorelyColorTokens(
      orangeAccent: Color.lerp(orangeAccent, other.orangeAccent, t)!,
      greenAccent: Color.lerp(greenAccent, other.greenAccent, t)!,
      creamSurface: Color.lerp(creamSurface, other.creamSurface, t)!,
      brownInk: Color.lerp(brownInk, other.brownInk, t)!,
      gradeA: Color.lerp(gradeA, other.gradeA, t)!,
      gradeB: Color.lerp(gradeB, other.gradeB, t)!,
      gradeC: Color.lerp(gradeC, other.gradeC, t)!,
      gradeD: Color.lerp(gradeD, other.gradeD, t)!,
      gradeF: Color.lerp(gradeF, other.gradeF, t)!,
    );
  }
}

/// Convenience getter for accessing [ScorelyColorTokens] from [BuildContext].
extension ScorelyThemeX on BuildContext {
  ScorelyColorTokens get scorelyColors =>
      Theme.of(this).extension<ScorelyColorTokens>() ?? ScorelyColorTokens.light;
}
