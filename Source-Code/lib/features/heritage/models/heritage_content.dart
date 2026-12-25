import 'package:equatable/equatable.dart';

/// Represents a historical era in the evolution of traditional Indian games.
class HeritageEra extends Equatable {
  const HeritageEra({
    required this.period,
    required this.title,
    required this.description,
    required this.relatedGameIds,
    required this.accentHex,
  });

  final String period;
  final String title;
  final String description;
  final List<String> relatedGameIds;
  final int accentHex;

  @override
  List<Object?> get props => [
        period,
        title,
        description,
        relatedGameIds,
        accentHex,
      ];
}

/// Describes why traditional Indian games matter culturally and socially.
class CulturalPillar extends Equatable {
  const CulturalPillar({
    required this.title,
    required this.summary,
    required this.accentHex,
    required this.iconKey,
  });

  final String title;
  final String summary;
  final int accentHex;
  final String iconKey;

  @override
  List<Object?> get props => [title, summary, accentHex, iconKey];
}

/// Connects a traditional festival or setting to classic Indian games.
class FestivalTradition extends Equatable {
  const FestivalTradition({
    required this.festival,
    required this.region,
    required this.story,
    required this.games,
  });

  final String festival;
  final String region;
  final String story;
  final List<String> games;

  @override
  List<Object?> get props => [festival, region, story, games];
}

/// Curated offline heritage narratives celebrating traditional Indian games.
abstract final class CulturalHeritageContent {
  static const List<HeritageEra> timeline = [
    HeritageEra(
      period: '2500 BCE – 500 BCE',
      title: 'Ancient Foundations & Early Play',
      description:
          'Archaeological finds from the Indus Valley reveal terracotta dice, game boards, and spinning tops — showing that structured strategy and play were central to Indian life from the earliest civilizations.',
      relatedGameIds: ['gilli-danda', 'kabaddi'],
      accentHex: 0xFFC85A17,
    ),
    HeritageEra(
      period: '300 BCE – 600 CE',
      title: 'Sangam Literature & Temple Carvings',
      description:
          'Classical Tamil poetry chronicles martial arts like Silambam, while stone engravings on temple courtyards preserve grids for board games played by devotees and travellers.',
      relatedGameIds: ['silambam', 'pallanguzhi'],
      accentHex: 0xFF2D7347,
    ),
    HeritageEra(
      period: '600 CE – 1700 CE',
      title: 'Moral Journeys & Royal Courtyards',
      description:
          'Games like Paramapadham taught ethics through ladders of virtue and snakes of vice. Dice and race games such as Dayakattai flourished on embroidered cloth mats and carved heirloom boards.',
      relatedGameIds: ['paramapadham', 'dayakattai'],
      accentHex: 0xFF6E4730,
    ),
    HeritageEra(
      period: '1700 CE – 1950 CE',
      title: 'Village Greens & Festival Spirit',
      description:
          'Neighborhood lanes echoed with Lagori, Kho-Kho, Bambaram, and festive Uriyadi gatherings, uniting children and elders across seasons without costly equipment.',
      relatedGameIds: ['lagori', 'kho-kho', 'bambaram', 'uriyadi'],
      accentHex: 0xFFD98218,
    ),
    HeritageEra(
      period: 'Today & Beyond',
      title: 'Revival & Living Preservation',
      description:
          'Modern schools, cultural clubs, and digital archives like SCORELY keep these timeless rules, stories, and scoring traditions alive for new generations worldwide.',
      relatedGameIds: ['kabaddi', 'pallanguzhi', 'silambam'],
      accentHex: 0xFF3A2418,
    ),
  ];

  static const List<CulturalPillar> pillars = [
    CulturalPillar(
      title: 'Community & Togetherness',
      summary:
          'Played on courtyards, verandas, and streets, these games bring grandparents, parents, and children together face-to-face.',
      accentHex: 0xFFC85A17,
      iconKey: 'players',
    ),
    CulturalPillar(
      title: 'Mental Math & Strategy',
      summary:
          'Counting seeds in Pallanguzhi and planning safe squares in Dayakattai naturally nurture arithmetic, foresight, and patience.',
      accentHex: 0xFF2D7347,
      iconKey: 'strategy',
    ),
    CulturalPillar(
      title: 'Fitness & Breath Control',
      summary:
          'Kabaddi, Kho-Kho, and Silambam build stamina, balance, lung capacity, and agile reflexes through joyful physical movement.',
      accentHex: 0xFF4F8A4B,
      iconKey: 'outdoor',
    ),
    CulturalPillar(
      title: 'Values & Life Lessons',
      summary:
          'Paramapadham weaves honesty, humility, and perseverance into play, turning every roll into a gentle moral reflection.',
      accentHex: 0xFF6E4730,
      iconKey: 'values',
    ),
    CulturalPillar(
      title: 'Eco-Friendly Craftsmanship',
      summary:
          'Carved wood, bamboo staves, cotton cords, clay pots, tamarind seeds, and flat stones celebrate sustainable local craft.',
      accentHex: 0xFFD98218,
      iconKey: 'craft',
    ),
    CulturalPillar(
      title: 'Regional Identity',
      summary:
          'Every state preserves unique names, songs, chants, and board designs — forming a vibrant tapestry of India’s living heritage.',
      accentHex: 0xFF3A2418,
      iconKey: 'region',
    ),
  ];

  static const List<FestivalTradition> festivals = [
    FestivalTradition(
      festival: 'Pongal & Harvest Gatherings',
      region: 'Tamil Nadu',
      story:
          'After harvest prayers, village courtyards come alive with Uriyadi pot-breaking, Kabaddi matches, and joyful family board games.',
      games: ['Uriyadi', 'Kabaddi', 'Dayakattai'],
    ),
    FestivalTradition(
      festival: 'Krishna Jayanthi',
      region: 'South India & Maharashtra',
      story:
          'Honoring playful childhood legends, blindfolded Uriyadi challenges bring neighbors together in cheering circles.',
      games: ['Uriyadi', 'Lagori'],
    ),
    FestivalTradition(
      festival: 'Vaikunta Ekadashi & Temple Nights',
      region: 'South India',
      story:
          'Families gather through quiet evenings to play Paramapadham, reflecting on virtue and patience square by square.',
      games: ['Paramapadham', 'Pallanguzhi'],
    ),
    FestivalTradition(
      festival: 'Monsoon & Summer Holidays',
      region: 'Pan-India',
      story:
          'Long afternoons become unforgettable with spinning Bambaram tops, Gilli Danda distance contests, and neighborhood Kho-Kho sprints.',
      games: ['Bambaram', 'Gilli Danda', 'Kho-Kho'],
    ),
  ];
}
