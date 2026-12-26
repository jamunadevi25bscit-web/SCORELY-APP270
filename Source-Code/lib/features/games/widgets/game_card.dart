import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_icons.dart';
import '../../../core/widgets/favourite_button.dart';
import '../../../data/models/traditional_game_model.dart';

/// Rich heritage card displaying a game's introduction, history, origin,
/// number of players, and required materials.
class GameCard extends StatelessWidget {
  const GameCard({
    super.key,
    required this.game,
    required this.number,
    required this.onTap,
    this.onHowToPlay,
  });

  final TraditionalGame game;
  final int number;
  final VoidCallback onTap;
  final VoidCallback? onHowToPlay;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final accent = Color(game.accentHex);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 6,
              width: double.infinity,
              color: accent,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header row: icon badge + title + difficulty
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Hero(
                            tag: 'game-icon-${game.id}',
                            child: Container(
                              width: 52,
                              height: 52,
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: accent.withValues(alpha: 0.28),
                                ),
                              ),
                              child: Icon(
                                AppIcons.forGameCategory(game.category),
                                color: accent,
                                size: 26,
                              ),
                            ),
                          ),
                          Positioned(
                            top: -5,
                            left: -5,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                color: accent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                number.toString().padLeft(2, '0'),
                                style: textTheme.labelSmall?.copyWith(
                                  color: Colors.white,
                                  fontSize: 9,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              game.name,
                              style: textTheme.titleLarge,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 3),
                            Text(
                              game.categoryLabel,
                              style: textTheme.bodySmall?.copyWith(
                                color: accent,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: colorScheme.outlineVariant),
                        ),
                        child: Text(
                          game.difficulty,
                          style: textTheme.labelSmall,
                        ),
                      ),
                      const SizedBox(width: 2),
                      FavouriteButton(
                        gameId: game.id,
                        gameName: game.name,
                        size: 20,
                        compact: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Origin, Environment & Players metadata chips
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      _MetaBadge(
                        icon: game.environment == GameEnvironment.indoor
                            ? AppIcons.indoor
                            : AppIcons.outdoorEnv,
                        label: game.environmentLabel,
                        color: colorScheme.tertiary,
                        backgroundColor: colorScheme.tertiaryContainer
                            .withValues(alpha: 0.72),
                      ),
                      _MetaBadge(
                        icon: AppIcons.location,
                        label: 'Origin: ${game.origin}',
                        color: colorScheme.secondary,
                        backgroundColor: colorScheme.secondaryContainer
                            .withValues(alpha: 0.65),
                      ),
                      _MetaBadge(
                        icon: AppIcons.players,
                        label: 'Players: ${game.playersLabel}',
                        color: colorScheme.primary,
                        backgroundColor: colorScheme.primaryContainer
                            .withValues(alpha: 0.65),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Introduction
                  _FieldHeading(
                    icon: AppIcons.info,
                    label: 'Introduction',
                    color: colorScheme.onSurface,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    game.summary,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.88),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // History highlight box
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: colorScheme.outlineVariant),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _FieldHeading(
                          icon: AppIcons.history,
                          label: 'History',
                          color: colorScheme.tertiary,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          game.history,
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Required materials chips
                  _FieldHeading(
                    icon: AppIcons.materials,
                    label: 'Required Materials',
                    color: colorScheme.onSurface,
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: game.materials
                        .map(
                          (item) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: colorScheme.surfaceContainerHighest
                                  .withValues(alpha: 0.55),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: colorScheme.outlineVariant,
                              ),
                            ),
                            child: Text(
                              item,
                              style: textTheme.labelSmall?.copyWith(
                                color: colorScheme.onSurface,
                              ),
                            ),
                          ),
                        )
                        .toList(growable: false),
                  ),
                  const SizedBox(height: 12),

                  // Footer action row
                  Row(
                    children: [
                      Text(
                        'View game details',
                        style: textTheme.labelMedium?.copyWith(color: accent),
                      ),
                      const SizedBox(width: 4),
                      Icon(AppIcons.arrowForward, size: 15, color: accent),
                      const Spacer(),
                      if (onHowToPlay != null)
                        TextButton.icon(
                          onPressed: onHowToPlay,
                          icon: const Icon(AppIcons.howToPlay, size: 16),
                          label: const Text('How to Play'),
                          style: TextButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FieldHeading extends StatelessWidget {
  const _FieldHeading({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: color),
        const SizedBox(width: 5),
        Text(
          label,
          style: textTheme.labelMedium?.copyWith(color: color),
        ),
      ],
    );
  }
}

class _MetaBadge extends StatelessWidget {
  const _MetaBadge({
    required this.icon,
    required this.label,
    required this.color,
    required this.backgroundColor,
  });

  final IconData icon;
  final String label;
  final Color color;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: textTheme.labelSmall?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
