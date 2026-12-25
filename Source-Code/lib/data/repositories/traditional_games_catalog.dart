import '../models/traditional_game_model.dart';

/// Curated offline catalog of 10 iconic traditional Indian games for SCORELY.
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
          'A classic mancala board game played with cowrie shells, tamarind seeds, or small pebbles distributed across carved wooden pits.',
      history:
          'Practiced for centuries across the Chola and Pandya regions of South India, Pallanguzhi was crafted into heirloom wooden boards passed down through generations.',
      materials: [
        'Carved wooden board (14 pits)',
        'Cowrie shells or tamarind seeds',
        'Small pebbles or beads',
      ],
      culturalNote:
          'Traditionally played during festivals and family afternoons across South India to sharpen counting and strategic foresight.',
      accentHex: 0xFFC85A17,
      isFeatured: true,
    ),
    TraditionalGame(
      id: 'kabaddi',
      name: 'Kabaddi',
      origin: 'Pan-India',
      category: GameCategory.outdoor,
      playersLabel: 'Teams (7v7)',
      difficulty: 'Hard',
      summary:
          'A high-energy breath-control contact sport where raiders tag opponents while continuously chanting "kabaddi".',
      history:
          'Dating back over 4,000 years in ancient India, Kabaddi evolved from rural fitness and combat drills into an international stadium sport.',
      materials: [
        'Flat open court (dirt or mat)',
        'Chalk or lime powder for lines',
        'Whistle & scoreboard',
      ],
      culturalNote:
          'One of the world’s oldest team sports with deep roots in Indian rural heritage and celebrated in championships worldwide.',
      accentHex: 0xFF2D7347,
      isFeatured: true,
    ),
    TraditionalGame(
      id: 'kho-kho',
      name: 'Kho-Kho',
      origin: 'Maharashtra',
      category: GameCategory.outdoor,
      playersLabel: 'Teams (9v9)',
      difficulty: 'Medium',
      summary:
          'A fast-paced chasing and dodging team game emphasizing agile turns, quick teamwork, and split-second reflexes.',
      history:
          'Originating in Maharashtra with roots in ancient chariot-era pursuit games, modern rules were formally codified in the early 20th century.',
      materials: [
        'Rectangular open ground',
        'Two wooden posts',
        'Lime powder & stopwatch',
      ],
      culturalNote:
          'Inspired by ancient pursuit tactics, Kho-Kho remains a beloved playground and inter-school championship sport across India.',
      accentHex: 0xFF4F8A4B,
    ),
    TraditionalGame(
      id: 'gilli-danda',
      name: 'Gilli Danda',
      origin: 'Pan-India',
      category: GameCategory.outdoor,
      playersLabel: '2+ Players',
      difficulty: 'Medium',
      summary:
          'A spirited street game played by flipping a short tapered wooden stick (gilli) and striking it far with a longer stick (danda).',
      history:
          'Played across the Indian subcontinent for more than 2,500 years, Gilli Danda is often regarded as a traditional precursor to modern bat-and-ball sports.',
      materials: [
        'Short tapered stick (Gilli)',
        'Long wooden stick (Danda)',
        'Small dug pit & open field',
      ],
      culturalNote:
          'Played across villages and towns for centuries, building hand-eye coordination, balance, and lively community spirit.',
      accentHex: 0xFFD98218,
    ),
    TraditionalGame(
      id: 'lagori',
      name: 'Lagori',
      origin: 'Karnataka & Pan-India',
      category: GameCategory.outdoor,
      playersLabel: 'Teams (4–9)',
      difficulty: 'Easy',
      summary:
          'Also known as Seven Stones or Pittu, teams knock down a stack of seven flat stones and race to rebuild it before being tagged by a ball.',
      history:
          'Mentioned in ancient Tamil and Kannada folk traditions (such as Bhagavata Purana references), Lagori became a beloved neighborhood game across every Indian region.',
      materials: [
        'Seven flat stones',
        'Soft rubber or cloth ball',
        'Open courtyard or street',
      ],
      culturalNote:
          'A nostalgic childhood classic across India that encourages teamwork, quick dodging, and joyful neighborhood play.',
      accentHex: 0xFF6E4730,
    ),
    TraditionalGame(
      id: 'uriyadi',
      name: 'Uriyadi',
      origin: 'Tamil Nadu',
      category: GameCategory.skill,
      playersLabel: 'Solo / Group',
      difficulty: 'Medium',
      summary:
          'A festive blindfolded skill challenge where players use a wooden pole to break a clay pot suspended high overhead.',
      history:
          'Inspired by childhood legends of Lord Krishna breaking butter pots (Dahi Handi traditions), Uriyadi has been celebrated at Tamil temple festivals for generations.',
      materials: [
        'Suspended earthen clay pot',
        'Blindfold cloth',
        'Wooden pole & rope',
      ],
      culturalNote:
          'Widely celebrated during Krishna Jayanthi and Pongal festivals, symbolizing focus, patience, and playful community cheer.',
      accentHex: 0xFFC85A17,
    ),
    TraditionalGame(
      id: 'paramapadham',
      name: 'Paramapadham',
      origin: 'South India',
      category: GameCategory.board,
      playersLabel: '2–6 Players',
      difficulty: 'Easy',
      summary:
          'The ancient Indian board game of virtues and vices — the original ancestor of modern Snakes and Ladders.',
      history:
          'Created in ancient India (also known as Moksha Patam) by spiritual teachers to illustrate life’s moral choices before travelling to Europe in the 19th century.',
      materials: [
        'Illustrated grid board',
        'Cowrie shells or dice',
        'Colored player tokens',
      ],
      culturalNote:
          'Created as a moral journey where ladders represent good deeds lifting the player upward and snakes symbolize setbacks.',
      accentHex: 0xFF2D7347,
      isFeatured: true,
    ),
    TraditionalGame(
      id: 'dayakattai',
      name: 'Dayakattai',
      origin: 'Tamil Nadu',
      category: GameCategory.dice,
      playersLabel: '2–4 Players',
      difficulty: 'Easy',
      summary:
          'A thrilling race board game played with two long four-sided brass dice rolled toward the safe center square on a 7×7 grid.',
      history:
          'Closely related to the ancient Indian game of Chaupar and Pachisi, Dayakattai is traditionally drawn on temple courtyards or stitched cloth mats across Tamil Nadu.',
      materials: [
        '7×7 marked game board',
        'Pair of brass Dayam dice',
        '4 tokens per player',
      ],
      culturalNote:
          'The unmistakable metallic chime of brass dayam dice evokes cherished family gatherings during Tamil festivals.',
      accentHex: 0xFF6E4730,
      isFeatured: true,
    ),
    TraditionalGame(
      id: 'bambaram',
      name: 'Bambaram',
      origin: 'Tamil Nadu',
      category: GameCategory.skill,
      playersLabel: '2+ Players',
      difficulty: 'Medium',
      summary:
          'Traditional wooden spinning-top game where players wind a cotton cord and launch tops with precision to spin, scoop, or knock rivals out.',
      history:
          'Crafted by South Indian wood-turners for centuries, Bambaram (Lattu across North India) became an iconic courtyard pastime showcasing balance and wrist skill.',
      materials: [
        'Turned wooden spinning top',
        'Iron/steel spinning nail tip',
        'Strong cotton winding cord',
      ],
      culturalNote:
          'A timeless craft toy shaped by local wood-turners that teaches wrist control, timing, and physics through play.',
      accentHex: 0xFFD98218,
    ),
    TraditionalGame(
      id: 'silambam',
      name: 'Silambam',
      origin: 'Tamil Nadu',
      category: GameCategory.martialArt,
      playersLabel: '1–2 Players',
      difficulty: 'Hard',
      summary:
          'An ancient weapon-based martial art centered on rhythmic bamboo staff spinning, agile footwork, and disciplined defense.',
      history:
          'Chronicled in Sangam-era Tamil literature dating back over 2,000 years, Silambam was practiced by warriors and monks and remains a celebrated heritage art today.',
      materials: [
        'Seasoned bamboo staff (kambu)',
        'Comfortable athletic attire',
        'Open flat practice ground',
      ],
      culturalNote:
          'Recorded in Sangam literature, Silambam preserves centuries of Tamil martial heritage, grace, and physical endurance.',
      accentHex: 0xFF3A2418,
    ),
  ];

  static List<TraditionalGame> get featured =>
      all.where((game) => game.isFeatured).toList(growable: false);

  static List<TraditionalGame> filter({
    String query = '',
    GameCategory? category,
  }) {
    final normalized = query.trim().toLowerCase();
    return all.where((game) {
      final matchesCategory = category == null || game.category == category;
      if (!matchesCategory) return false;
      if (normalized.isEmpty) return true;
      return game.name.toLowerCase().contains(normalized) ||
          game.origin.toLowerCase().contains(normalized) ||
          game.categoryLabel.toLowerCase().contains(normalized) ||
          game.summary.toLowerCase().contains(normalized) ||
          game.history.toLowerCase().contains(normalized) ||
          game.materials.any((m) => m.toLowerCase().contains(normalized));
    }).toList(growable: false);
  }

  static List<TraditionalGame> search(String query) => filter(query: query);

  /// Looks up a traditional game by its unique [id], or returns `null`.
  static TraditionalGame? byId(String id) {
    for (final game in all) {
      if (game.id == id) return game;
    }
    return null;
  }
}
