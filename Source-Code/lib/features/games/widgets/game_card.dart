import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_icons.dart';
import '../../../core/widgets/favourite_button.dart';
import '../../../core/widgets/game_photo.dart';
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
            // Editorial photograph header banner
            SizedBox(
              height: 184,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: 'game-photo-${game.id}',
                    child: GamePhoto(
                      game: game,
                      fallbackIconSize: 48,
                    ),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0x55000000),
                          Color(0x00000000),
                          Color(0x991D130E),
                        ],
                        stops: [0.0, 0.45, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: accent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        number.toString().padLeft(2, '0'),
                        style: textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Material(
                      color: Colors.black.withValues(alpha: 0.42),
                      shape: const CircleBorder(),
                      child: FavouriteButton(
                        gameId: game.id,
                        gameName: game.name,
                        activeColor: Colors.redAccent.shade100,
                        inactiveColor: Colors.white,
                        size: 20,
                        compact: true,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 14,
                    right: 14,
                    bottom: 10,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                game.name,
                                style: textTheme.titleLarge?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                game.categoryLabel,
                                style: textTheme.labelSmall?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.90),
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
                            color: Colors.black.withValues(alpha: 0.48),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.28),
                            ),
                          ),
                          child: Text(
                            game.difficulty,
                            style: textTheme.labelSmall?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 4,
              width: double.infinity,
              color: accent,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
