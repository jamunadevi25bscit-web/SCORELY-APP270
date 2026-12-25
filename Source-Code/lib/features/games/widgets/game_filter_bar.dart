import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_icons.dart';
import '../../../data/models/traditional_game_model.dart';
import '../../../data/repositories/traditional_games_catalog.dart';

/// Reusable filter control offering Indoor/Outdoor/All segmented selection
/// plus horizontal game-category filter chips.
class GameFilterBar extends StatelessWidget {
  const GameFilterBar({
    super.key,
    required this.selectedEnvironment,
    required this.selectedCategory,
    required this.onEnvironmentChanged,
    required this.onCategoryChanged,
  });

  final GameEnvironment? selectedEnvironment;
  final GameCategory? selectedCategory;
  final ValueChanged<GameEnvironment?> onEnvironmentChanged;
  final ValueChanged<GameCategory?> onCategoryChanged;

  static String categoryLabel(GameCategory category) => switch (category) {
        GameCategory.board => 'Board',
        GameCategory.outdoor => 'Outdoor',
        GameCategory.strategy => 'Strategy',
        GameCategory.dice => 'Dice',
        GameCategory.skill => 'Skill',
        GameCategory.martialArt => 'Martial Art',
      };

  @override
  Widget build(BuildContext context) {
    final allCount = TraditionalGamesCatalog.all.length;
    final indoorCount = TraditionalGamesCatalog.indoor.length;
    final outdoorCount = TraditionalGamesCatalog.outdoor.length;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            width: double.infinity,
            child: SegmentedButton<GameEnvironment?>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment<GameEnvironment?>(
                  value: null,
                  icon: const Icon(AppIcons.explore, size: 16),
                  label: Text('All ($allCount)'),
                ),
                ButtonSegment<GameEnvironment?>(
                  value: GameEnvironment.indoor,
                  icon: const Icon(AppIcons.indoor, size: 16),
                  label: Text('Indoor ($indoorCount)'),
                ),
                ButtonSegment<GameEnvironment?>(
                  value: GameEnvironment.outdoor,
                  icon: const Icon(AppIcons.outdoorEnv, size: 16),
                  label: Text('Outdoor ($outdoorCount)'),
                ),
              ],
              selected: {selectedEnvironment},
              onSelectionChanged: (selection) =>
                  onEnvironmentChanged(selection.first),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: const Text('All Categories'),
                  selected: selectedCategory == null,
                  onSelected: (_) => onCategoryChanged(null),
                ),
              ),
              ...GameCategory.values.map((category) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(categoryLabel(category)),
                    selected: selectedCategory == category,
                    onSelected: (selected) =>
                        onCategoryChanged(selected ? category : null),
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}
