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
      howToPlaySteps: [
        'Place 5 seeds (or shells) into each of the 14 pits so each player controls one row of 7 pits.',
        'On your turn, pick up all seeds from any one pit on your side.',
        'Move counter-clockwise and drop one seed into each pit you pass.',
        'When your last seed lands in a non-empty pit, scoop up all seeds in that pit and keep distributing.',
        'If your last seed lands in an empty pit, collect all seeds from the pit immediately after it and end your turn.',
        'Continue alternating turns until one player has no seeds left to play in their row.',
      ],
      rules: [
        'Each player may only start a turn by selecting a non-empty pit from their own row of 7 pits.',
        'Seeds must be dropped strictly one per pit moving in a counter-clockwise direction.',
        'Landing on a non-empty pit triggers a continuous relay pickup until an empty pit is reached.',
        'A turn ends with a capture only when the last seed lands in an empty pit followed by a pit containing seeds.',
      ],
      regulations: [
        'Players must keep captured seeds in their own side tray visible until counting.',
        'No touching or rearranging seeds inside pits once a move has begun.',
        'If two consecutive empty pits appear, the player receives no capture and yields the turn.',
      ],
      winningRule:
          'The player who captures the most seeds at the end of the round wins.',
      playTip:
          'Count ahead before choosing a starting pit so your final seed lands right before a full opponent pit.',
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
      howToPlaySteps: [
        'Mark a rectangular court split into two halves and form two teams of 7 players.',
        'One team sends a raider into the opponent’s half while chanting "kabaddi" without taking a breath.',
        'The raider tries to touch one or more defenders and cross the midline before running out of breath.',
        'Defenders link up to tackle or hold the raider inside their half until the chant breaks.',
        'Tagged defenders step out for each successful raid; if the raider is caught, the raider steps out.',
        'Teams alternate raids across two halves, reviving out players whenever their side scores a point.',
      ],
      rules: [
        'The raider must chant "kabaddi" continuously and audibly from crossing the midline until returning.',
        'A valid raid requires crossing the baulk line (or tagging at least one defender).',
        'Standard match duration is two 20-minute halves with a 5-minute halftime break.',
        'Each out defender scores 1 point and revives one previously out player on the raiding team.',
      ],
      regulations: [
        'Pulling hair, biting, kicking, or grabbing clothing is strictly prohibited.',
        'Players stepping out of bounds outside an active struggle are declared out immediately.',
        'Maximum raid duration is 30 seconds; failing to return yields a point to the defending side.',
      ],
      winningRule:
          'The team with the highest total points after both halves wins the match.',
      playTip:
          'Keep your knees bent, stay light on your toes, and save enough breath to sprint safely back across the midline.',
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
      howToPlaySteps: [
        'Mark a central lane with two wooden posts at the ends and seat 8 chasers facing alternate directions.',
        'The 9th active chaser starts at a post while the first 3 defenders enter the field.',
        'The active chaser runs to tap a defender out, moving in one direction between the posts.',
        'To pass the chase to a teammate, touch a seated chaser’s back and shout "Kho!".',
        'The newly activated chaser sprints out in the direction they are facing to continue the pursuit.',
        'After the timed inning, both teams swap chasing and defending roles.',
      ],
      rules: [
        'Nine chasers play on the field: eight sit in the central lane facing alternate sides and one actively chases.',
        'An active chaser may change direction only by touching one of the end wooden posts.',
        'Defenders enter in batches of three; once all three are out, the next trio must enter immediately.',
        'A valid "Kho!" requires firmly touching a seated teammate’s shoulder/back while saying "Kho" clearly.',
      ],
      regulations: [
        'Chasers must not cross the central lane line except when going around a post.',
        'Seated chasers cannot stand or obstruct runners until receiving a valid "Kho!".',
        'Pushing, tripping, or blocking defenders with arms is declared a foul.',
      ],
      winningRule:
          'Each tagged defender earns 1 point; the team with more points after both innings wins.',
      playTip:
          'Pass the "Kho!" clearly as soon as a defender crosses a teammate’s line to trap them with sudden speed changes.',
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
      howToPlaySteps: [
        'Dig a small shallow pit on flat open ground and balance the tapered gilli across it.',
        'Use the danda to flick the gilli upward into the air out of the pit.',
        'While the gilli is airborne, swing the danda sharply to hit it as far as possible.',
        'Opponents stand in the field trying to catch the gilli before it touches the ground (an instant out).',
        'If it lands safely, measure the distance from the pit to the gilli using danda lengths as your score.',
        'Players rotate turns after completing their chances or getting caught out.',
      ],
      rules: [
        'The batter gets up to three attempts to strike the gilli once it is flipped from the pit.',
        'If a fielder catches the gilli cleanly in the air, the batter is immediately out.',
        'Distance points are counted from the pit to the resting gilli in whole danda lengths.',
        'In throwing-out variants, if a fielder throws the gilli onto the danda laid across the pit, the batter is out.',
      ],
      regulations: [
        'Ensure an open playing zone free of windows, vehicles, and passing pedestrians.',
        'Fielders must remain at a safe distance while the batter swings the danda.',
        'Use smooth, splinter-free wooden sticks with rounded ends for safety.',
      ],
      winningRule:
          'The player or team accumulating the highest measured distance score wins.',
      playTip:
          'Always call out clearly before swinging and keep fielders at a safe distance while watching the tapered tip.',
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
      howToPlaySteps: [
        'Stack the seven flat stones vertically from largest at the bottom to smallest on top inside a circle.',
        'Divide into two teams: Seekers (who break and rebuild the stack) and Hitters (who guard it with the ball).',
        'Seekers take turns rolling or throwing the soft ball to knock down the stack.',
        'Once the stones fall, Seekers scatter and dodge while trying to restack all seven stones.',
        'Hitters pass the ball quickly to gently tag Seekers below the shoulders with the ball.',
        'If Seekers complete the stack and shout "Lagori!", they score a point; if all Seekers are tagged, Hitters win the round.',
      ],
      rules: [
        'Each Seeker team gets three throws to knock down the seven-stone pile before switching roles.',
        'A catch off a stone bounce without knocking the pile down counts as a missed chance.',
        'Seekers must stack all seven stones neatly inside the marked circle and call out "Lagori!" to win the round.',
        'Hitters may pass the ball to teammates but cannot run while holding it in strict rules.',
      ],
      regulations: [
        'Use only a soft rubber, tennis, or cloth ball to prevent injury.',
        'Throws must be aimed below the shoulders; headshots are strictly forbidden and void the tag.',
        'Respect boundary lines — players stepping outside the court are considered out for that round.',
      ],
      winningRule:
          'The team that scores the most completed "Lagori!" rounds wins the game.',
      playTip:
          'Work together as decoys to pull the ball away while a teammate quietly rebuilds the stone tower.',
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
      howToPlaySteps: [
        'Hang an earthen clay pot safely overhead using a rope in an open courtyard or festival ground.',
        'Keep spectators well outside the swinging radius of the wooden pole.',
        'Tie a blindfold snugly around the player’s eyes and gently spin them around three times.',
        'Hand the player the wooden pole and let them orient themselves by listening to cheers and clues.',
        'The player takes measured steps forward and gets one or two swings to strike the hanging pot.',
        'Next participant steps up if the pot remains unbroken (or raised slightly on a rope in festive versions).',
      ],
      rules: [
        'Every participant must wear a verified opaque blindfold before beginning the turn.',
        'Players are gently spun a consistent number of times (traditionally 3 full turns) at the starting line.',
        'Each player receives a fixed limit of swings (1 or 2) agreed upon before the event starts.',
        'A strike counts as a win only when the clay pot is cleanly cracked or broken.',
      ],
      regulations: [
        'Spectators and rope holders must stay well outside the marked safety circle.',
        'Use a lightweight, smooth wooden pole free of splinters or sharp edges.',
        'Do not peek beneath the blindfold; removing it early disqualifies the attempt.',
      ],
      winningRule:
          'The player who successfully strikes and breaks the suspended pot wins the prize.',
      playTip:
          'Walk slowly with your feet feeling the straight path and visualize the pot’s height before swinging gently upward.',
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
      howToPlaySteps: [
        'Place each player’s colored token at the starting square (Square 1) of the illustrated board.',
        'Roll the dice or cast cowrie shells in turns; move forward by the exact number rolled.',
        'When your token lands at the bottom of a ladder, climb straight up to the higher square (representing virtue).',
        'If your token lands on a snake’s head, slide down to the square at its tail (representing a setback).',
        'Rolling the highest value (such as 6 or 1 on traditional rolls) often grants an extra bonus turn.',
        'An exact roll is required to land on the final Paramapadham square at the top.',
      ],
      rules: [
        'Players take turns in clockwise order using the same agreed dice or cowrie shell set.',
        'Landing on the base of a ladder moves the token upward immediately; landing on a snake head moves it down.',
        'Multiple tokens may occupy the same square peacefully without capturing each other.',
        'Reaching the final square requires an exact roll; overshooting leaves the token in place.',
      ],
      regulations: [
        'Dice or cowrie shells must be cast fairly onto the flat surface without dropping off the board.',
        'Confirm the opening rule (whether rolling a 1 or 6 is required to start) before play begins.',
        'Tokens must be moved square by square aloud so all players can verify the position.',
      ],
      winningRule:
          'The first player to reach the final square at the top of the board wins.',
      playTip:
          'Read the traditional virtue or vice printed on each ladder and snake square — the story is half the fun!',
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
      howToPlaySteps: [
        'Each player takes 4 tokens and places them at their home edge of the 7×7 grid.',
        'Roll both brass Dayam dice together; roll a 1 ("Dayam") to unlock a token and enter the board.',
        'Advance your tokens counter-clockwise along the outer loop based on the rolled total (1, 2, 3, 4, 5, 6, or 12).',
        'Crossed safe squares protect your token; landing on an opponent’s unprotected token sends it back home.',
        'Rolling 1, 5, 6, or 12 grants another roll immediately (three high rolls in a row cancel out in classic rules).',
        'Guide all four tokens inward along your inner lane to reach the center "Pazham" (home) square.',
      ],
      rules: [
        'A token may enter play only when a player rolls a "Dayam" (total of 1).',
        'Two blank faces count as 12; otherwise the rolled value equals the sum of pips facing upward.',
        'A player must capture at least one opponent token before entering the inner home lane in classic house rules.',
        'Bonus turns are awarded for rolling 1, 5, 6, or 12, and after capturing an opponent token.',
      ],
      regulations: [
        'Roll the brass dice together in a clean toss without sliding or intentionally orienting faces.',
        'In traditional play, rolling three consecutive bonus numbers forfeits that entire turn sequence.',
        'Tokens on crossed safe squares ("Malai") cannot be captured by opponents.',
      ],
      winningRule:
          'The first player to safely bring all 4 tokens into the center home square wins.',
      playTip:
          'Spread your tokens across safe marked squares early so an opponent cannot capture your entire lead in one roll.',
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
      howToPlaySteps: [
        'Draw a small target circle on flat hard ground to mark the spinning arena.',
        'Hold the top upside down and wind the cotton cord tightly around the grooved wooden body starting at the nail tip.',
        'Loop the loose cord end firmly around your middle or pinky finger and grip the top securely.',
        'Throw the top downward at a slight angle while swiftly pulling your hand back so the cord unspools.',
        'Once spinning smoothly, try scooping the active top onto your palm using the cord or loop.',
        'In challenge play, aim your launch to knock a stationary rival top out of the target circle.',
      ],
      rules: [
        'Each player must successfully spin their top inside the marked circle to stay in play.',
        'A top that fails to spin or stops outside the boundary becomes the target inside the circle.',
        'In scooping matches, only a live spinning top lifted cleanly onto the palm counts as valid.',
        'A target top knocked cleanly past the circle line earns points or completes the challenge.',
      ],
      regulations: [
        'Stand clear of the launch arc; never throw a top directly toward another player’s feet.',
        'Play on flat, hard earth or concrete — avoid fragile tiled floors that can chip.',
        'Inspect the iron nail tip before play to ensure it is firmly seated inside the wooden body.',
      ],
      winningRule:
          'The player whose top spins the longest, gets scooped cleanly, or knocks rival tops outside the circle wins.',
      playTip:
          'Wind the cord neatly without overlapping coils — a smooth release creates a much faster, steadier spin.',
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
      howToPlaySteps: [
        'Choose a seasoned bamboo staff matched roughly to your eyebrow height and inspect a clear practice area.',
        'Begin with a respectful bow ("Vanakkam") and warm up wrists, shoulders, hips, and ankles.',
        'Stand in a balanced low stance with knees slightly bent and grip the staff loosely at its center.',
        'Practice basic figure-eight ("Ettu") wrist spins on both sides of the body to build control and rhythm.',
        'Combine footwork patterns (stepping diagonally and pivoting smoothly) with defensive blocking arcs.',
        'In friendly sparring (touch-point format), score light controlled taps while maintaining posture and respect.',
      ],
      rules: [
        'Every demonstration or bout opens and closes with a traditional bow of mutual respect.',
        'Staff length should match the practitioner’s height (typically reaching the brow or forehead).',
        'In touch-point sparring, points are awarded only for clean, controlled taps on permitted target zones.',
        'Dropping the staff or stepping outside the competition ring results in a penalty or warning.',
      ],
      regulations: [
        'Sparring must always occur under qualified instructor supervision using safe, flexible staves.',
        'Strikes to the face, throat, spine, or joints are strictly prohibited in friendly bouts.',
        'Check bamboo staves for cracks or splits before every session to prevent splintering.',
      ],
      winningRule:
          'In demonstration play, grace and control shine; in sparring, the participant with more clean defensive taps wins.',
      playTip:
          'Let your wrists lead the spin rather than forcing with your arms, and always practice under a trained instructor when sparring.',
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
          game.materials.any((m) => m.toLowerCase().contains(normalized)) ||
          game.howToPlaySteps
              .any((s) => s.toLowerCase().contains(normalized)) ||
          game.rules.any((r) => r.toLowerCase().contains(normalized)) ||
          game.regulations.any((r) => r.toLowerCase().contains(normalized));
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
