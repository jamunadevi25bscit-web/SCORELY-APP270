import 'package:equatable/equatable.dart';

/// Represents a single multiple-choice question with four answer options.
class QuizQuestion extends Equatable {
  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.topic,
    this.relatedGameId,
  });

  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String topic;
  final String? relatedGameId;

  String get correctAnswer => options[correctIndex];

  @override
  List<Object?> get props => [
        id,
        question,
        options,
        correctIndex,
        explanation,
        topic,
        relatedGameId,
      ];
}

/// Curated offline bank of 12 traditional Indian games quiz questions.
abstract final class TraditionalGamesQuizBank {
  static const List<QuizQuestion> all = [
    QuizQuestion(
      id: 'q1',
      question: 'How many pits are on a classic Pallanguzhi wooden board?',
      options: ['10 pits', '12 pits', '14 pits', '16 pits'],
      correctIndex: 2,
      topic: 'Pallanguzhi',
      relatedGameId: 'pallanguzhi',
      explanation:
          'A traditional Pallanguzhi board has 14 pits — 7 on each player’s row. Its name derives from Tamil "pathinangu kuzhi" (fourteen pits).',
    ),
    QuizQuestion(
      id: 'q2',
      question: 'Which ancient Indian game is the original ancestor of modern Snakes and Ladders?',
      options: ['Dayakattai', 'Paramapadham', 'Pallanguzhi', 'Lagori'],
      correctIndex: 1,
      topic: 'Paramapadham',
      relatedGameId: 'paramapadham',
      explanation:
          'Paramapadham (also known as Moksha Patam) taught virtues with ladders and setbacks with snakes before travelling to Europe in the 1890s.',
    ),
    QuizQuestion(
      id: 'q3',
      question: 'What must a Kabaddi raider continuously chant while entering the opponent’s half?',
      options: ['Kho', 'Lagori', 'Kabaddi', 'Dayam'],
      correctIndex: 2,
      topic: 'Kabaddi',
      relatedGameId: 'kabaddi',
      explanation:
          'A Kabaddi raider must chant "kabaddi" without taking a breath from crossing the midline until safely returning home.',
    ),
    QuizQuestion(
      id: 'q4',
      question: 'In Dayakattai, what is the score when both brass dice show blank faces (0 + 0)?',
      options: ['0 points', '6 points', '8 points', '12 points'],
      correctIndex: 3,
      topic: 'Dayakattai',
      relatedGameId: 'dayakattai',
      explanation:
          'Rolling two blank faces on traditional four-sided brass Dayam dice scores 12 and awards an immediate bonus roll!',
    ),
    QuizQuestion(
      id: 'q5',
      question: 'How many players from each team take the field at once in standard Kho-Kho?',
      options: ['7 players', '9 players', '11 players', '5 players'],
      correctIndex: 1,
      topic: 'Kho-Kho',
      relatedGameId: 'kho-kho',
      explanation:
          'Nine chasers play on the field in Kho-Kho: 8 sit along the central lane facing alternate sides while 1 actively pursues runners.',
    ),
    QuizQuestion(
      id: 'q6',
      question: 'How many flat stones are stacked vertically to play Lagori (Seven Stones)?',
      options: ['5 stones', '6 stones', '7 stones', '9 stones'],
      correctIndex: 2,
      topic: 'Lagori',
      relatedGameId: 'lagori',
      explanation:
          'Lagori — also called Seven Stones or Pittu — uses a stack of 7 flat stones ordered largest at the bottom to smallest on top.',
    ),
    QuizQuestion(
      id: 'q7',
      question: 'In Gilli Danda, what is the "gilli"?',
      options: [
        'The longer striking stick',
        'The short tapered wooden stick',
        'The shallow pit on the ground',
        'The boundary rope',
      ],
      correctIndex: 1,
      topic: 'Gilli Danda',
      relatedGameId: 'gilli-danda',
      explanation:
          'The "gilli" is the short tapered stick flipped upward out of the pit, while the "danda" is the longer stick used to strike it.',
    ),
    QuizQuestion(
      id: 'q8',
      question: 'Which festival is most famously associated with Uriyadi pot-breaking in Tamil Nadu?',
      options: [
        'Diwali & Holi',
        'Krishna Jayanthi & Pongal',
        'Onam & Vishu',
        'Baisakhi',
      ],
      correctIndex: 1,
      topic: 'Uriyadi',
      relatedGameId: 'uriyadi',
      explanation:
          'Uriyadi is warmly celebrated during Krishna Jayanthi and Pongal, honoring playful legends of Lord Krishna breaking butter pots.',
    ),
    QuizQuestion(
      id: 'q9',
      question: 'What primary traditional weapon is used in the Tamil martial art of Silambam?',
      options: [
        'Wooden shield',
        'Cotton rope',
        'Seasoned bamboo staff',
        'Brass mace',
      ],
      correctIndex: 2,
      topic: 'Silambam',
      relatedGameId: 'silambam',
      explanation:
          'Silambam centers on rhythmic spinning, blocking, and nimble footwork with a seasoned bamboo staff (kambu) matched to eyebrow height.',
    ),
    QuizQuestion(
      id: 'q10',
      question: 'Which scientific principle keeps a spinning Bambaram top upright?',
      options: [
        'Magnetic attraction',
        'Gyroscopic stability & angular momentum',
        'Static electricity',
        'Air buoyancy',
      ],
      correctIndex: 1,
      topic: 'Bambaram',
      relatedGameId: 'bambaram',
      explanation:
          'When flicked sharply with a cotton cord, angular momentum creates gyroscopic stability that keeps the wooden top spinning upright.',
    ),
    QuizQuestion(
      id: 'q11',
      question: 'What is the Kabaddi bonus for putting out every player on the opposing team called?',
      options: ['Super Raid', 'Lona (All-Out)', 'Dayam', 'Pasu Bonus'],
      correctIndex: 1,
      topic: 'Kabaddi Scoring',
      relatedGameId: 'kabaddi',
      explanation:
          'An All-Out (known as Lona) awards +2 bonus points when every defender on the opposing team has been put out.',
    ),
    QuizQuestion(
      id: 'q12',
      question: 'Which of these games is traditionally classified as an Indoor board or strategy game?',
      options: ['Lagori', 'Kho-Kho', 'Pallanguzhi', 'Gilli Danda'],
      correctIndex: 2,
      topic: 'Heritage & Categories',
      relatedGameId: 'pallanguzhi',
      explanation:
          'Pallanguzhi is a classic indoor strategy game played on carved wooden boards, alongside Paramapadham and Dayakattai.',
    ),
  ];
}
