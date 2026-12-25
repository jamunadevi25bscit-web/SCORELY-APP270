import 'package:equatable/equatable.dart';

/// Thematic grouping for trivia and historical facts.
enum FactCategory { history, globalImpact, scienceAndSkill, culture }

/// Represents a single interesting fact or historical insight about
/// traditional Indian games.
class GameFact extends Equatable {
  const GameFact({
    required this.id,
    required this.title,
    required this.fact,
    required this.historicalContext,
    required this.eraLabel,
    required this.category,
    required this.accentHex,
    this.relatedGameId,
  });

  final String id;
  final String title;
  final String fact;
  final String historicalContext;
  final String eraLabel;
  final FactCategory category;
  final int accentHex;
  final String? relatedGameId;

  String get categoryLabel => switch (category) {
        FactCategory.history => 'History',
        FactCategory.globalImpact => 'Global Impact',
        FactCategory.scienceAndSkill => 'Science & Skill',
        FactCategory.culture => 'Culture',
      };

  @override
  List<Object?> get props => [
        id,
        title,
        fact,
        historicalContext,
        eraLabel,
        category,
        accentHex,
        relatedGameId,
      ];
}

/// Curated offline collection of 12 fascinating facts & historical insights.
abstract final class InterestingFactsCatalog {
  static const List<GameFact> all = [
    GameFact(
      id: 'paramapadham-snakes',
      title: 'The Original Snakes & Ladders',
      fact:
          'Modern Snakes and Ladders began in ancient India as Paramapadham (also called Moksha Patam), a game designed to teach children about karma, virtues, and consequences.',
      historicalContext:
          'Traditional Indian boards often carried more snakes than ladders to remind players that choosing good habits requires steady effort before travelling to Britain in the 1890s.',
      eraLabel: 'Ancient India',
      category: FactCategory.globalImpact,
      accentHex: 0xFF2D7347,
      relatedGameId: 'paramapadham',
    ),
    GameFact(
      id: 'kabaddi-breath',
      title: 'Over 4,000 Years of Breath Control',
      fact:
          'Kabaddi is one of the world’s oldest continuous team sports — raiders must chant "kabaddi" without taking a single breath to prove they have not paused.',
      historicalContext:
          'Historically practiced in rural India to train stamina, lung strength, and teamwork, Kabaddi later featured in the Asian Games and international leagues worldwide.',
      eraLabel: '4,000+ Years',
      category: FactCategory.history,
      accentHex: 0xFF2D7347,
      relatedGameId: 'kabaddi',
    ),
    GameFact(
      id: 'pallanguzhi-stone',
      title: 'Game Boards Carved in Temple Stone',
      fact:
          'Centuries-old Pallanguzhi grids are literally etched into the stone floors of historic South Indian temple mandapams — proof that play belonged beside community life.',
      historicalContext:
          'Travellers, pilgrims, and village elders used cowrie shells or tamarind seeds on these permanent stone pits to share quiet hours of counting strategy.',
      eraLabel: 'Chola & Pandya Era',
      category: FactCategory.history,
      accentHex: 0xFFC85A17,
      relatedGameId: 'pallanguzhi',
    ),
    GameFact(
      id: 'gilli-danda-precursor',
      title: 'A 2,500-Year-Old Precursor to Cricket',
      fact:
          'Many historians consider Gilli Danda an ancient forerunner of modern bat-and-ball games like cricket, baseball, and tip-cat.',
      historicalContext:
          'Played for over two millennia across villages and towns, the tapered wooden gilli rewards timing, angle judgment, and fearless outfield catching.',
      eraLabel: '2,500+ Years',
      category: FactCategory.globalImpact,
      accentHex: 0xFFD98218,
      relatedGameId: 'gilli-danda',
    ),
    GameFact(
      id: 'silambam-sangam',
      title: 'Chronicled in Sangam Tamil Poetry',
      fact:
          'The graceful spinning bamboo staff art of Silambam gets its name from the Tamil word "silam" (hill) and "kambu" (bamboo), referencing its rhythmic whooshing sound.',
      historicalContext:
          'Classical Sangam texts such as Silappadikaram and ancient trade accounts mention Silambam staves being exported from South India across the ancient world.',
      eraLabel: 'Sangam Era',
      category: FactCategory.history,
      accentHex: 0xFF3A2418,
      relatedGameId: 'silambam',
    ),
    GameFact(
      id: 'dayakattai-brass',
      title: 'Why Dayakattai Has Only 1, 2, 3, 0',
      fact:
          'Instead of six-sided cubes, traditional Dayakattai uses long four-sided brass dice marked with 1, 2, 3, and blank — where rolling two blanks awards a thrilling 12!',
      historicalContext:
          'Cast by traditional metalsmiths, the resonant metallic chime of brass dice became an unmistakable sound of Pongal afternoons and family reunions in Tamil Nadu.',
      eraLabel: 'Classical South India',
      category: FactCategory.scienceAndSkill,
      accentHex: 0xFF6E4730,
      relatedGameId: 'dayakattai',
    ),
    GameFact(
      id: 'bambaram-physics',
      title: 'Playground Lessons in Angular Momentum',
      fact:
          'Every time a player winds a cotton cord and flicks a Bambaram top upright, they are demonstrating gyroscopic stability and rotational physics in real time.',
      historicalContext:
          'Shaped on simple lathes by village wood-turners, wooden tops (known as Lattu in North India) taught generations balance, force control, and patience.',
      eraLabel: 'Living Craft',
      category: FactCategory.scienceAndSkill,
      accentHex: 0xFFD98218,
      relatedGameId: 'bambaram',
    ),
    GameFact(
      id: 'kho-kho-chariots',
      title: 'Inspired by Chariot-Era Pursuit Tactics',
      fact:
          'Kho-Kho’s alternating seated row and crisp "Kho!" tag relay reflect ancient strategic pursuit formations known as "Rathera" in Maharashtra.',
      historicalContext:
          'Modern competitive rules were codified in the early 1900s, turning a beloved open-ground chase game into an iconic school and national championship sport.',
      eraLabel: 'Ancient to 1900s',
      category: FactCategory.history,
      accentHex: 0xFF4F8A4B,
      relatedGameId: 'kho-kho',
    ),
    GameFact(
      id: 'lagori-names',
      title: 'One Game, A Dozen Regional Names',
      fact:
          'Lagori is celebrated across almost every corner of India under unique names: Seven Stones, Pittu, Satoliya, Ezhu Kallu, and Dikori.',
      historicalContext:
          'References to stacking seven stones appear in ancient South Indian folk lore and Bhagavata Purana traditions, uniting children with zero expensive gear.',
      eraLabel: 'Pan-India',
      category: FactCategory.culture,
      accentHex: 0xFF6E4730,
      relatedGameId: 'lagori',
    ),
    GameFact(
      id: 'uriyadi-festivals',
      title: 'Guided Only by Cheers & Sound',
      fact:
          'In Uriyadi, blindfolded players must track a suspended clay pot purely through spatial memory and the joyful rhythmic guidance of surrounding villagers.',
      historicalContext:
          'Rooted in Krishna Jayanthi and Pongal celebrations, Uriyadi honors playful legends of Lord Krishna and turns street corners into cheering community stages.',
      eraLabel: 'Festival Tradition',
      category: FactCategory.culture,
      accentHex: 0xFFC85A17,
      relatedGameId: 'uriyadi',
    ),
    GameFact(
      id: 'pallanguzhi-math',
      title: 'Built-In Mental Arithmetic Trainer',
      fact:
          'A single game of Pallanguzhi involves dozens of rapid addition, subtraction, and modular counting steps — keeping both children’s and elders’ minds razor-sharp.',
      historicalContext:
          'Even the classic name derives from "pathinangu kuzhi" (fourteen pits), showing how Tamil naming directly captured the game’s symmetric design.',
      eraLabel: 'Tamil Tradition',
      category: FactCategory.scienceAndSkill,
      accentHex: 0xFFC85A17,
      relatedGameId: 'pallanguzhi',
    ),
    GameFact(
      id: 'eco-friendly-materials',
      title: 'Naturally Zero-Plastic & Sustainable',
      fact:
          'Nearly every traditional Indian game uses biodegradable, locally sourced items — tamarind seeds, cowrie shells, bamboo, flat stones, cotton string, and earthen clay.',
      historicalContext:
          'Long before sustainability became a modern movement, Indian folk play celebrated handcrafted heirloom objects designed to be repaired and cherished for decades.',
      eraLabel: 'Timeless Heritage',
      category: FactCategory.culture,
      accentHex: 0xFF2D7347,
    ),
  ];

  static List<GameFact> filter({
    String query = '',
    FactCategory? category,
  }) {
    final normalized = query.trim().toLowerCase();
    return all.where((item) {
      final matchesCategory = category == null || item.category == category;
      if (!matchesCategory) return false;
      if (normalized.isEmpty) return true;
      return item.title.toLowerCase().contains(normalized) ||
          item.fact.toLowerCase().contains(normalized) ||
          item.historicalContext.toLowerCase().contains(normalized) ||
          item.eraLabel.toLowerCase().contains(normalized) ||
          item.categoryLabel.toLowerCase().contains(normalized);
    }).toList(growable: false);
  }
}
