import 'package:equatable/equatable.dart';

/// Broad category for traditional Indian games.
enum GameCategory { board, outdoor, strategy, dice, skill, martialArt }

/// Whether a traditional game is primarily played indoors or outdoors.
enum GameEnvironment { indoor, outdoor }

/// Describes a single scoring event or point-calculation rule for a game.
class ScoringItem extends Equatable {
  const ScoringItem({
    required this.event,
    required this.value,
    required this.note,
  });

  final String event;
  final String value;
  final String note;

  @override
  List<Object?> get props => [event, value, note];
}

/// Domain model representing a traditional Indian game featured in SCORELY.
class TraditionalGame extends Equatable {
  const TraditionalGame({
    required this.id,
    required this.name,
    required this.origin,
    required this.category,
    required this.environment,
    required this.playersLabel,
    required this.difficulty,
    required this.summary,
    required this.history,
    required this.materials,
    required this.howToPlaySteps,
    required this.rules,
    required this.regulations,
    required this.scoringMethod,
    required this.pointCalculations,
    required this.winningRule,
    required this.playTip,
    required this.culturalNote,
    required this.accentHex,
    this.isFeatured = false,
  });

  final String id;
  final String name;
  final String origin;
  final GameCategory category;
  final GameEnvironment environment;
  final String playersLabel;
  final String difficulty;

  /// Short introduction to how the game is played.
  final String summary;

  /// Historical background and heritage timeline.
  final String history;

  /// Traditional items and equipment needed to play.
  final List<String> materials;

  /// Simple step-by-step instructions explaining how to play.
  final List<String> howToPlaySteps;

  /// Core gameplay rules for the traditional game.
  final List<String> rules;

  /// Fair-play, safety, and conduct regulations.
  final List<String> regulations;

  /// Overview of how score and progress are tracked.
  final String scoringMethod;

  /// Breakdown of point calculations or scoring events.
  final List<ScoringItem> pointCalculations;

  /// Concise summary of how a player or team wins.
  final String winningRule;

  /// Friendly tip for new players.
  final String playTip;

  /// Cultural note highlighting community significance.
  final String culturalNote;

  final int accentHex;
  final bool isFeatured;

  String get categoryLabel => switch (category) {
        GameCategory.board => 'Board',
        GameCategory.outdoor => 'Outdoor',
        GameCategory.strategy => 'Strategy',
        GameCategory.dice => 'Dice',
        GameCategory.skill => 'Skill',
        GameCategory.martialArt => 'Martial Art',
      };

  String get environmentLabel => switch (environment) {
        GameEnvironment.indoor => 'Indoor',
        GameEnvironment.outdoor => 'Outdoor',
      };

  /// Bundled editorial photograph asset path for this game.
  String get imageAsset => 'assets/images/games/$id.jpg';

  @override
  List<Object?> get props => [
        id,
        name,
        origin,
        category,
        environment,
        playersLabel,
        difficulty,
        summary,
        history,
        materials,
        howToPlaySteps,
        rules,
        regulations,
        scoringMethod,
        pointCalculations,
        winningRule,
        playTip,
        culturalNote,
        accentHex,
        isFeatured,
      ];
}
