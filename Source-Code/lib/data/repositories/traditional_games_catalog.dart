import '../models/traditional_game_model.dart';

/// Curated offline catalog of traditional Indian games for SCORELY.
abstract final class TraditionalGamesCatalog {
  static const List<TraditionalGame> all = [
    TraditionalGame(
      id: 'pallanguzhi',
      name: 'Pallanguzhi',
      origin: 'Tamil Nadu',
      category: GameCategory.strategy,
      playersLabel: '2 Players',
      difficulty: 'Medium',
      summary:
          'A classic mancala board game played with cowrie shells, tamarind seeds, or small pebbles across carved wooden pits.',
      culturalNote:
          'Traditionally played during festivals and family gatherings across South India to sharpen mental arithmetic.',
      accentHex: 0xFFC85A17,
      isFeatured: true,
    ),
    TraditionalGame(
      id: 'pachisi',
      name: 'Pachisi',
      origin: 'North India',
      category: GameCategory.board,
      playersLabel: '2–4 Players',
      difficulty: 'Easy',
      summary:
          'India’s royal cross-and-circle board game played with cowrie shells — the timeless ancestor of modern Ludo.',
      culturalNote:
          'Historically played on embroidered cloth boards and even life-size marble courtyards during the Mughal era.',
      accentHex: 0xFF2D7347,
      isFeatured: true,
    ),
    TraditionalGame(
      id: 'dayakattai',
      name: 'Dayakattai',
      origin: 'South India',
      category: GameCategory.dice,
      playersLabel: '2–4 Players',
      difficulty: 'Easy',
      summary:
          'A fast-paced race game using long four-sided brass dice rolled across a symmetric 7×7 grid board.',
      culturalNote:
          'Long brass dice produce a signature chime that evokes nostalgic afternoons across Tamil households.',
      accentHex: 0xFF6E4730,
      isFeatured: true,
    ),
    TraditionalGame(
      id: 'aadu-puli-aattam',
      name: 'Aadu Puli Aattam',
      origin: 'Tamil Nadu',
      category: GameCategory.strategy,
      playersLabel: '2 Players',
      difficulty: 'Hard',
      summary:
          'An asymmetric hunt game pitting three tigers against fifteen goats on a triangular temple-grid board.',
      culturalNote:
          'Carvings of this board are etched right into stone floors of ancient South Indian temples.',
      accentHex: 0xFFD98218,
      isFeatured: true,
    ),
    TraditionalGame(
      id: 'gilli-danda',
      name: 'Gilli Danda',
      origin: 'Pan-India',
      category: GameCategory.outdoor,
      playersLabel: '2+ Players',
      difficulty: 'Medium',
      summary:
          'A lively street game played with a short tapered wooden stick (gilli) and a longer striker stick (danda).',
      culturalNote:
          'Played across villages and towns for centuries, blending hand-eye coordination with spirited teamwork.',
      accentHex: 0xFF2D7347,
    ),
    TraditionalGame(
      id: 'kabaddi',
      name: 'Kabaddi',
      origin: 'Pan-India',
      category: GameCategory.outdoor,
      playersLabel: 'Teams',
      difficulty: 'Hard',
      summary:
          'A high-energy breath-control tag sport combining agility, strategy, and fearless team raids.',
      culturalNote:
          'One of the world’s oldest contact sports, celebrated globally with deep roots in Indian rural heritage.',
      accentHex: 0xFFC85A17,
    ),
    TraditionalGame(
      id: 'kho-kho',
      name: 'Kho-Kho',
      origin: 'Maharashtra',
      category: GameCategory.outdoor,
      playersLabel: 'Teams',
      difficulty: 'Medium',
      summary:
          'A dynamic chasing and dodging team game emphasizing quick directional turns and sharp reflexes.',
      culturalNote:
          'Rooted in ancient chariot-era pursuit traditions and widely played in schools across India.',
      accentHex: 0xFF4F8A4B,
    ),
    TraditionalGame(
      id: 'carrom',
      name: 'Carrom',
      origin: 'India',
      category: GameCategory.tabletop,
      playersLabel: '2–4 Players',
      difficulty: 'Easy',
      summary:
          'A precision tabletop flicking game where players pocket wooden coins and the prized red queen.',
      culturalNote:
          'A staple of Indian living rooms, clubs, and monsoon evenings bringing all generations together.',
      accentHex: 0xFF6E4730,
    ),
  ];

  static List<TraditionalGame> get featured =>
      all.where((game) => game.isFeatured).toList(growable: false);

  static List<TraditionalGame> search(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return all;
    return all
        .where(
          (game) =>
              game.name.toLowerCase().contains(normalized) ||
              game.origin.toLowerCase().contains(normalized) ||
              game.categoryLabel.toLowerCase().contains(normalized) ||
              game.summary.toLowerCase().contains(normalized),
        )
        .toList(growable: false);
  }
}
