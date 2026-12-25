import 'package:equatable/equatable.dart';

/// Describes a Tamil Nadu traditional game's cultural background & significance.
class TamilGameSpotlight extends Equatable {
  const TamilGameSpotlight({
    required this.gameId,
    required this.tamilScript,
    required this.setting,
    required this.background,
    required this.importance,
  });

  final String gameId;
  final String tamilScript;
  final String setting;
  final String background;
  final String importance;

  @override
  List<Object?> get props => [
        gameId,
        tamilScript,
        setting,
        background,
        importance,
      ];
}

/// Highlights a broader cultural theme rooted in Tamil Nadu's gaming heritage.
class TamilCulturalTheme extends Equatable {
  const TamilCulturalTheme({
    required this.title,
    required this.description,
    required this.accentHex,
  });

  final String title;
  final String description;
  final int accentHex;

  @override
  List<Object?> get props => [title, description, accentHex];
}

/// Curated offline content celebrating Tamil Nadu's traditional games.
abstract final class TamilNaduGamesContent {
  static const String heading = 'Tamil Nadu Traditional Games';
  static const String tamilSubtitle = 'தமிழ்நாட்டின் பாரம்பரிய விளையாட்டுகள்';
  static const String overview =
      'From the carved mandapams of ancient Chola and Pandya temples to lively Pongal courtyards and quiet thinnai verandas, Tamil Nadu has nurtured some of India’s most enduring indoor, festival, craft, and martial games. These traditions blend mathematical brilliance, rhythmic artistry, and warm community fellowship.';

  static const List<TamilCulturalTheme> culturalThemes = [
    TamilCulturalTheme(
      title: 'Sangam Literature & Valor',
      description:
          'Ancient Tamil texts such as Silappadikaram and Purananuru record bamboo-staff martial discipline, rhythm, and courtyard play as pillars of a balanced life.',
      accentHex: 0xFFC85A17,
    ),
    TamilCulturalTheme(
      title: 'Temple Courtyard Engravings',
      description:
          'Stone grids for Pallanguzhi and Dayakattai remain etched on centuries-old temple floors, reminding us how play naturally accompanied pilgrimage and gathering.',
      accentHex: 0xFF2D7347,
    ),
    TamilCulturalTheme(
      title: 'Pongal & Festival Gatherings',
      description:
          'Harvest festivals and Krishna Jayanthi unite whole neighborhoods around joyous Uriyadi challenges, spinning tops, and multigenerational family matches.',
      accentHex: 0xFFD98218,
    ),
    TamilCulturalTheme(
      title: 'Local Wood & Brass Craft',
      description:
          'Heirloom rosewood boards, hand-turned wooden Bambaram tops, and chiming brass Dayam dice sustain traditional Tamil artisan livelihoods.',
      accentHex: 0xFF6E4730,
    ),
  ];

  static const List<TamilGameSpotlight> spotlights = [
    TamilGameSpotlight(
      gameId: 'pallanguzhi',
      tamilScript: 'பல்லாங்குழி',
      setting: 'Thinnai verandas & temple halls',
      background:
          'Traditionally crafted from teak or rosewood with 14 lotus-shaped pits, Pallanguzhi was played by women and elders during calm afternoons and festive gatherings across Tamilakam.',
      importance:
          'Builds rapid mental counting, forward planning, fine motor dexterity, and patience across generations.',
    ),
    TamilGameSpotlight(
      gameId: 'dayakattai',
      tamilScript: 'தாயக்கட்டை',
      setting: 'Family courtyards & Pongal nights',
      background:
          'Beloved across Tamil households, Dayakattai uses long four-sided brass dice whose resonant metallic chime instantly evokes nostalgia, laughter, and friendly rivalry.',
      importance:
          'Teaches probability, turn-taking, resilience after setbacks, and brings multiple age groups together around one cloth mat.',
    ),
    TamilGameSpotlight(
      gameId: 'uriyadi',
      tamilScript: 'உறியடி',
      setting: 'Village streets & temple festivals',
      background:
          'A celebratory highlight of Krishna Jayanthi and Pongal, blindfolded participants aim a wooden pole to shatter an earthen pot suspended overhead amidst rhythmic cheering.',
      importance:
          'Encourages spatial listening, courage, trust in community cues, and joyful festival unity.',
    ),
    TamilGameSpotlight(
      gameId: 'bambaram',
      tamilScript: 'பம்பரம்',
      setting: 'Schoolyards & sandy village lanes',
      background:
          'Shaped by local wood-turners and launched with a deft flick of a cotton cord, Bambaram turned simple neighborhood squares into arenas of precision and friendly skill.',
      importance:
          'Demonstrates rotational physics, hand-eye coordination, and supports handcrafted sustainable wooden toys.',
    ),
    TamilGameSpotlight(
      gameId: 'silambam',
      tamilScript: 'சிலம்பம்',
      setting: 'Akhadas & cultural academies',
      background:
          'Referenced in Sangam-era Tamil literature over 2,000 years ago, Silambam weaves nimble footwork, breath rhythm, and bamboo-staff artistry into a respected living martial tradition.',
      importance:
          'Cultivates self-discipline, focus, cardiovascular endurance, mutual respect, and pride in Tamil martial heritage.',
    ),
  ];

  /// Closely associated South Indian companion classic cherished in Tamil homes.
  static const String companionGameId = 'paramapadham';
  static const String companionTamilScript = 'பரமபதம்';
  static const String companionNote =
      'Played through temple festival nights across Tamil Nadu, Paramapadham teaches life’s virtues and vices through ladders of goodness and snakes of temptation.';
}
