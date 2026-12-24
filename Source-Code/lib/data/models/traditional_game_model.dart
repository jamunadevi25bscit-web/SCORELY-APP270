import 'package:equatable/equatable.dart';

/// Broad category for traditional Indian games.
enum GameCategory { board, outdoor, strategy, dice, tabletop }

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
  final String summary;
  final String culturalNote;
  final int accentHex;
  final bool isFeatured;

  String get categoryLabel => switch (category) {
        GameCategory.board => 'Board Game',
        GameCategory.outdoor => 'Outdoor',
        GameCategory.strategy => 'Strategy',
        GameCategory.dice => 'Dice Game',
        GameCategory.tabletop => 'Tabletop',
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
        culturalNote,
        accentHex,
        isFeatured,
      ];
}
