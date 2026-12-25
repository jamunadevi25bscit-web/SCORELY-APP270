import 'package:equatable/equatable.dart';

/// A single scoreable action button inside the interactive score calculator.
class CalculatorAction extends Equatable {
  const CalculatorAction({
    required this.id,
    required this.label,
    required this.points,
    required this.description,
  });

  final String id;
  final String label;
  final int points;
  final String description;

  @override
  List<Object?> get props => [id, label, points, description];
}

/// Configuration for a traditional game supported by the Score Calculator.
class CalculatorGameConfig extends Equatable {
  const CalculatorGameConfig({
    required this.gameId,
    required this.gameName,
    required this.unitLabel,
    required this.sideALabel,
    required this.sideBLabel,
    required this.accentHex,
    required this.actions,
    this.scoringHint,
  });

  final String gameId;
  final String gameName;
  final String unitLabel;
  final String sideALabel;
  final String sideBLabel;
  final int accentHex;
  final List<CalculatorAction> actions;
  final String? scoringHint;

  @override
  List<Object?> get props => [
        gameId,
        gameName,
        unitLabel,
        sideALabel,
        sideBLabel,
        accentHex,
        actions,
        scoringHint,
      ];
}

/// Predefined calculator configurations for games with clear numeric scoring.
abstract final class ScoreCalculatorConfigs {
  static const List<CalculatorGameConfig> all = [
    CalculatorGameConfig(
      gameId: 'kabaddi',
      gameName: 'Kabaddi',
      unitLabel: 'pts',
      sideALabel: 'Team A',
      sideBLabel: 'Team B',
      accentHex: 0xFF2D7347,
      scoringHint: 'Standard Kabaddi match points across two halves.',
      actions: [
        CalculatorAction(
          id: 'touch',
          label: 'Touch Point',
          points: 1,
          description: 'Raider tags a defender safely',
        ),
        CalculatorAction(
          id: 'tackle',
          label: 'Tackle Point',
          points: 1,
          description: 'Defenders catch the raider',
        ),
        CalculatorAction(
          id: 'bonus',
          label: 'Bonus Line',
          points: 1,
          description: 'Bonus line crossed with 6–7 defenders',
        ),
        CalculatorAction(
          id: 'super_tackle',
          label: 'Super Tackle',
          points: 2,
          description: 'Tackle with 3 or fewer defenders',
        ),
        CalculatorAction(
          id: 'all_out',
          label: 'All-Out (Lona)',
          points: 2,
          description: 'Bonus for wiping out rival team',
        ),
      ],
    ),
    CalculatorGameConfig(
      gameId: 'pallanguzhi',
      gameName: 'Pallanguzhi',
      unitLabel: 'seeds',
      sideALabel: 'Player 1',
      sideBLabel: 'Player 2',
      accentHex: 0xFFC85A17,
      scoringHint: 'Count captured shells or seeds in each player’s tray.',
      actions: [
        CalculatorAction(
          id: 'seed',
          label: 'Single Seed',
          points: 1,
          description: 'Regular captured seed or shell',
        ),
        CalculatorAction(
          id: 'pasu',
          label: 'Pasu Bonus',
          points: 4,
          description: 'Pit reaching exactly 4 seeds',
        ),
        CalculatorAction(
          id: 'pit_full',
          label: 'Full Pit (5)',
          points: 5,
          description: 'One complete starting pit worth',
        ),
        CalculatorAction(
          id: 'sweep',
          label: 'Big Capture',
          points: 10,
          description: 'End-of-round remaining seed sweep',
        ),
      ],
    ),
    CalculatorGameConfig(
      gameId: 'kho-kho',
      gameName: 'Kho-Kho',
      unitLabel: 'pts',
      sideALabel: 'Team A',
      sideBLabel: 'Team B',
      accentHex: 0xFF4F8A4B,
      scoringHint: 'Chasing team earns 1 point per runner put out.',
      actions: [
        CalculatorAction(
          id: 'tag',
          label: 'Defender Out',
          points: 1,
          description: 'Active chaser tags a runner',
        ),
        CalculatorAction(
          id: 'boundary',
          label: 'Boundary Exit',
          points: 1,
          description: 'Runner steps out of bounds',
        ),
        CalculatorAction(
          id: 'late_entry',
          label: 'Late Entry',
          points: 1,
          description: 'Next batch enters past time limit',
        ),
      ],
    ),
    CalculatorGameConfig(
      gameId: 'gilli-danda',
      gameName: 'Gilli Danda',
      unitLabel: 'dandas',
      sideALabel: 'Player 1',
      sideBLabel: 'Player 2',
      accentHex: 0xFFD98218,
      scoringHint: 'Measure hit distance in full danda stick lengths.',
      actions: [
        CalculatorAction(
          id: 'danda_1',
          label: 'Single Length',
          points: 1,
          description: '1 full danda length distance',
        ),
        CalculatorAction(
          id: 'danda_2',
          label: 'Double Tap',
          points: 2,
          description: '2× bonus for mid-air tap',
        ),
        CalculatorAction(
          id: 'danda_3',
          label: 'Triple Tap',
          points: 3,
          description: '3× bonus for double juggle',
        ),
        CalculatorAction(
          id: 'long_hit',
          label: 'Long Hit (+5)',
          points: 5,
          description: 'Quick-add 5 danda lengths',
        ),
      ],
    ),
    CalculatorGameConfig(
      gameId: 'lagori',
      gameName: 'Lagori',
      unitLabel: 'pts',
      sideALabel: 'Team A',
      sideBLabel: 'Team B',
      accentHex: 0xFF6E4730,
      scoringHint: 'Track completed 7-stone rebuilds and defensive sweeps.',
      actions: [
        CalculatorAction(
          id: 'rebuild',
          label: 'Lagori! Rebuild',
          points: 1,
          description: 'Seekers rebuild all 7 stones',
        ),
        CalculatorAction(
          id: 'tagged_all',
          label: 'Team Tagged Out',
          points: 1,
          description: 'Hitters tag out all seekers',
        ),
        CalculatorAction(
          id: 'clean_break',
          label: '1st-Throw Break',
          points: 2,
          description: 'Bonus for flattening stack first try',
        ),
      ],
    ),
    CalculatorGameConfig(
      gameId: 'bambaram',
      gameName: 'Bambaram',
      unitLabel: 'pts',
      sideALabel: 'Player 1',
      sideBLabel: 'Player 2',
      accentHex: 0xFFD98218,
      scoringHint: 'Score spins, live palm scoops, and circle knockouts.',
      actions: [
        CalculatorAction(
          id: 'spin',
          label: 'Arena Spin',
          points: 1,
          description: 'Valid spin inside target circle',
        ),
        CalculatorAction(
          id: 'scoop',
          label: 'Palm Scoop',
          points: 2,
          description: 'Clean live top scoop onto palm',
        ),
        CalculatorAction(
          id: 'knockout',
          label: 'Circle Knockout',
          points: 3,
          description: 'Knock rival top outside the ring',
        ),
      ],
    ),
  ];

  static CalculatorGameConfig? byGameId(String? gameId) {
    if (gameId == null) return null;
    for (final config in all) {
      if (config.gameId == gameId) return config;
    }
    return null;
  }
}
