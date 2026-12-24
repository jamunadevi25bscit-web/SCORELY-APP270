import 'package:equatable/equatable.dart';

/// Broad category for traditional Indian games.
enum GameCategory { board, outdoor, strategy, dice, skill, martialArt }

/// Domain model representing a traditional Indian game featured in SCORELY.
class TraditionalGame extends Equatable {
  const TraditionalGame({
    required this.id,
    required this.name,
    required this.origin,
    required this.category,
    required this.playersLabel,
    required this.difficulty,
    required this.summary,
    required this.history,
    required this.materials,
    required this.culturalNote,
    required this.accentHex,
    this.isFeatured = false,
  });

  final String id;
  final String name;
  final String origin;
  final GameCategory category;
  final String playersLabel;
  final String difficulty;

  /// Short introduction to how the game is played.
  final String summary;

  /// Historical background and heritage timeline.
  final String history;

  /// Traditional items and equipment needed to play.
  final List<String> materials;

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

  @override
  List<Object?> get props => [
        id,
        name,
        origin,
        category,
        playersLabel,
        difficulty,
        summary,
        history,
        materials,
        culturalNote,
        accentHex,
        isFeatured,
      ];
}
