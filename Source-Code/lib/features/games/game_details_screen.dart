import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_icons.dart';
import '../../core/widgets/favourite_button.dart';
import '../../data/models/traditional_game_model.dart';
import '../../data/repositories/traditional_games_catalog.dart';

/// Full-screen heritage details page displaying a traditional Indian game's
/// introduction, history, origin, number of players, required materials,
/// and cultural significance.
class GameDetailsScreen extends StatelessWidget {
  const GameDetailsScreen({super.key, required this.gameId});

  final String gameId;

  @override
  Widget build(BuildContext context) {
    final game = TraditionalGamesCatalog.byId(gameId);
    if (game == null) {
      return _GameNotFoundView(gameId: gameId);
    }

    final allGames = TraditionalGamesCatalog.all;
    final index = allGames.indexOf(game);
    final number = index + 1;
    final previousGame = index > 0 ? allGames[index - 1] : null;
    final nextGame = index < allGames.length - 1 ? allGames[index + 1] : null;

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = Color(game.accentHex);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 228,
            pinned: true,
            stretch: true,
            backgroundColor: accent,
            foregroundColor: Colors.white,
            leading: IconButton(
              tooltip: 'Back',
              icon: const Icon(AppIcons.arrowBack),
              onPressed: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go(AppRoutes.games);
                }
              },
            ),
            actions: [
              FavouriteButton(
                gameId: game.id,
                gameName: game.name,
                activeColor: Colors.white,
                inactiveColor: Colors.white70,
              ),
              const SizedBox(width: 4),
            ],
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.fromLTRB(56, 0, 16, 14),
              title: Text(
                game.name,
                style: textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              background: _HeroBanner(
                game: game,
                number: number,
                totalCount: allGames.length,
                accent: accent,
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 32),
            sliver: SliverList.list(
              children: [
                // Quick Facts row: Origin, Players, Difficulty
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _FactCard(
                        icon: AppIcons.location,
                        label: 'Origin',
                        value: game.origin,
                        color: colorScheme.secondary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _FactCard(
                        icon: AppIcons.players,
                        label: 'Players',
                        value: game.playersLabel,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _FactCard(
                        icon: AppIcons.grade,
                        label: 'Difficulty',
                        value: game.difficulty,
                        color: colorScheme.tertiary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                // Prominent How to Play, Rules & Scoring action buttons
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => context.push(
                      AppRoutes.howToPlayPath(game.id),
                    ),
                    icon: const Icon(AppIcons.howToPlay, size: 19),
                    label: Text(
                      'How to Play ${game.name}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => context.push(
                          AppRoutes.rulesForGamePath(game.id),
                        ),
                        icon: const Icon(AppIcons.rules, size: 18),
                        label: const Text('Rules'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => context.push(
                          AppRoutes.scoringForGamePath(game.id),
                        ),
                        icon: const Icon(AppIcons.scoring, size: 18),
                        label: const Text('Scoring'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Game Introduction
                _SectionCard(
                  icon: AppIcons.info,
                  iconColor: accent,
                  title: 'Game Introduction',
                  child: Text(
                    game.summary,
                    style: textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.92),
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // History
                _SectionCard(
                  icon: AppIcons.history,
                  iconColor: colorScheme.tertiary,
                  title: 'History',
                  backgroundColor: isDark
                      ? colorScheme.surfaceContainerHigh
                      : colorScheme.surfaceContainerLow,
                  child: Text(
                    game.history,
                    style: textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.90),
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // Required Materials
                _SectionCard(
                  icon: AppIcons.materials,
                  iconColor: colorScheme.primary,
                  title: 'Required Materials',
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${game.materials.length} items',
                      style: textTheme.labelSmall?.copyWith(
                        color: colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  child: Column(
                    children: [
                      for (var i = 0; i < game.materials.length; i++) ...[
                        if (i > 0) const SizedBox(height: 10),
                        _MaterialRow(
                          index: i + 1,
                          label: game.materials[i],
                          accent: accent,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Cultural Significance
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colorScheme.secondaryContainer
                        .withValues(alpha: isDark ? 0.55 : 0.72),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: colorScheme.secondary.withValues(alpha: 0.28),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            AppIcons.historyEdu,
                            color: colorScheme.secondary,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Cultural Significance',
                            style: textTheme.titleMedium?.copyWith(
                              color: colorScheme.onSecondaryContainer,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        game.culturalNote,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),

                // Previous / Next navigation
                if (previousGame != null || nextGame != null)
                  Row(
                    children: [
                      Expanded(
                        child: previousGame != null
                            ? OutlinedButton.icon(
                                onPressed: () => context.pushReplacement(
                                  AppRoutes.gameDetailsPath(previousGame.id),
                                ),
                                icon: const Icon(AppIcons.arrowBack, size: 18),
                                label: Text(
                                  previousGame.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              )
                            : const SizedBox.shrink(),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: nextGame != null
                            ? FilledButton.icon(
                                onPressed: () => context.pushReplacement(
                                  AppRoutes.gameDetailsPath(nextGame.id),
                                ),
                                icon: const Icon(
                                  AppIcons.arrowForward,
                                  size: 18,
                                ),
                                iconAlignment: IconAlignment.end,
                                label: Text(
                                  nextGame.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({
    required this.game,
    required this.number,
    required this.totalCount,
    required this.accent,
  });

  final TraditionalGame game;
  final int number;
  final int totalCount;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final darkerAccent = Color.lerp(accent, const Color(0xFF1D130E), 0.42)!;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [accent, darkerAccent],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            right: -36,
            top: -36,
            child: Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.14),
                  width: 18,
                ),
              ),
            ),
          ),
          Positioned(
            left: -24,
            bottom: -44,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 44, 20, 56),
              child: Row(
                children: [
                  Hero(
                    tag: 'game-icon-${game.id}',
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.35),
                          width: 1.5,
                        ),
                      ),
                      child: Icon(
                        AppIcons.forGameCategory(game.category),
                        color: Colors.white,
                        size: 36,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            'GAME ${number.toString().padLeft(2, '0')} OF $totalCount • ${game.environmentLabel.toUpperCase()} • ${game.categoryLabel.toUpperCase()}',
                            style: textTheme.labelSmall?.copyWith(
                              color: Colors.white,
                              letterSpacing: 0.8,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(
                              AppIcons.location,
                              color: Colors.white70,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                game.origin,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.9),
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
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
          ),
        ],
      ),
    );
  }
}

class _FactCard extends StatelessWidget {
  const _FactCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        child: Column(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: textTheme.labelSmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 3),
            Text(
              value,
              style: textTheme.titleSmall?.copyWith(fontSize: 12.5),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.child,
    this.trailing,
    this.backgroundColor,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final Widget child;
  final Widget? trailing;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      color: backgroundColor,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: iconColor, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(title, style: textTheme.titleMedium),
                ),
                ?trailing,
              ],
            ),
            const SizedBox(height: 10),
            child,
          ],
        ),
      ),
    );
  }
}

class _MaterialRow extends StatelessWidget {
  const _MaterialRow({
    required this.index,
    required this.label,
    required this.accent,
  });

  final int index;
  final String label;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 26,
            height: 26,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: Text(
              '$index',
              style: textTheme.labelSmall?.copyWith(
                color: accent,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Icon(
            AppIcons.checkCircle,
            size: 18,
            color: colorScheme.secondary,
          ),
        ],
      ),
    );
  }
}

class _GameNotFoundView extends StatelessWidget {
  const _GameNotFoundView({required this.gameId});

  final String gameId;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(AppIcons.arrowBack),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.games);
            }
          },
        ),
        title: const Text('Game Not Found'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                AppIcons.search,
                size: 48,
                color: colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: 12),
              Text('Game not found', style: textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(
                'We could not find a traditional game matching "$gameId".',
                style: textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => context.go(AppRoutes.games),
                icon: const Icon(AppIcons.explore, size: 18),
                label: const Text('Browse All Games'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
