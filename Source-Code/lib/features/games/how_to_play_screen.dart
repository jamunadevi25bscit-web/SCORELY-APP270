import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_icons.dart';
import '../../data/repositories/traditional_games_catalog.dart';

/// Interactive step-by-step guide teaching players how to play any of
/// SCORELY's 10 traditional Indian games.
class HowToPlayScreen extends StatefulWidget {
  const HowToPlayScreen({super.key, required this.gameId});

  final String gameId;

  @override
  State<HowToPlayScreen> createState() => _HowToPlayScreenState();
}

class _HowToPlayScreenState extends State<HowToPlayScreen> {
  final Set<int> _completedSteps = <int>{};

  void _toggleStep(int index) {
    setState(() {
      if (!_completedSteps.add(index)) {
        _completedSteps.remove(index);
      }
    });
  }

  void _resetSteps() {
    setState(_completedSteps.clear);
  }

  @override
  void didUpdateWidget(covariant HowToPlayScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.gameId != widget.gameId) {
      _completedSteps.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final game = TraditionalGamesCatalog.byId(widget.gameId);
    if (game == null) {
      return _HowToPlayNotFoundView(gameId: widget.gameId);
    }

    final allGames = TraditionalGamesCatalog.all;
    final index = allGames.indexOf(game);
    final previousGame = index > 0 ? allGames[index - 1] : null;
    final nextGame = index < allGames.length - 1 ? allGames[index + 1] : null;

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = Color(game.accentHex);

    final totalSteps = game.howToPlaySteps.length;
    final doneCount = _completedSteps.length;
    final progress = totalSteps > 0 ? doneCount / totalSteps : 0.0;
    final allDone = totalSteps > 0 && doneCount == totalSteps;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(AppIcons.arrowBack),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.gameDetailsPath(game.id));
            }
          },
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('How to Play'),
            Text(
              game.name,
              style: textTheme.bodySmall?.copyWith(color: accent),
            ),
          ],
        ),
        actions: [
          if (doneCount > 0)
            IconButton(
              tooltip: 'Reset checklist',
              icon: const Icon(AppIcons.refresh),
              onPressed: _resetSteps,
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          // Header summary banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: accent.withValues(alpha: isDark ? 0.5 : 0.3),
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  accent.withValues(alpha: isDark ? 0.30 : 0.14),
                  colorScheme.surfaceContainerLow,
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        AppIcons.forGameCategory(game.category),
                        color: accent,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(game.name, style: textTheme.titleLarge),
                          const SizedBox(height: 2),
                          Text(
                            '${game.origin} • ${game.playersLabel} • ${game.difficulty}',
                            style: textTheme.bodySmall?.copyWith(color: accent),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(AppIcons.trophy, color: accent, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        game.winningRule,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Progress card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        allDone ? AppIcons.checkCircle : AppIcons.howToPlay,
                        color: allDone
                            ? colorScheme.secondary
                            : colorScheme.primary,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          allDone
                              ? 'Ready to play ${game.name}!'
                              : 'Step-by-Step Guide',
                          style: textTheme.titleMedium,
                        ),
                      ),
                      Text(
                        '$doneCount/$totalSteps done',
                        style: textTheme.labelMedium?.copyWith(
                          color: allDone
                              ? colorScheme.secondary
                              : colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 7,
                      color: allDone
                          ? colorScheme.secondary
                          : colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Tap any step to check it off as you learn or set up.',
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Numbered interactive timeline steps
          for (var i = 0; i < totalSteps; i++) ...[
            _StepTimelineCard(
              stepNumber: i + 1,
              instruction: game.howToPlaySteps[i],
              isCompleted: _completedSteps.contains(i),
              isLast: i == totalSteps - 1,
              accent: accent,
              onTap: () => _toggleStep(i),
            ),
          ],
          const SizedBox(height: 12),

          // Quick materials reminder
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        AppIcons.materials,
                        color: colorScheme.primary,
                        size: 19,
                      ),
                      const SizedBox(width: 8),
                      Text('What You Need', style: textTheme.titleMedium),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: game.materials
                        .map(
                          (item) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: colorScheme.surfaceContainerLow,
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
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Friendly tip card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.secondaryContainer
                  .withValues(alpha: isDark ? 0.55 : 0.72),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: colorScheme.secondary.withValues(alpha: 0.28),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  AppIcons.lightbulb,
                  color: colorScheme.secondary,
                  size: 22,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Player Tip',
                        style: textTheme.titleSmall?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        game.playTip,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),

          // Previous / Next guide navigation
          if (previousGame != null || nextGame != null)
            Row(
              children: [
                Expanded(
                  child: previousGame != null
                      ? OutlinedButton.icon(
                          onPressed: () => context.pushReplacement(
                            AppRoutes.howToPlayPath(previousGame.id),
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
                            AppRoutes.howToPlayPath(nextGame.id),
                          ),
                          icon: const Icon(AppIcons.arrowForward, size: 18),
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
    );
  }
}

class _StepTimelineCard extends StatelessWidget {
  const _StepTimelineCard({
    required this.stepNumber,
    required this.instruction,
    required this.isCompleted,
    required this.isLast,
    required this.accent,
    required this.onTap,
  });

  final int stepNumber;
  final String instruction;
  final bool isCompleted;
  final bool isLast;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Timeline badge + connector line
          SizedBox(
            width: 36,
            child: Column(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isCompleted ? colorScheme.secondary : accent,
                    shape: BoxShape.circle,
                  ),
                  child: isCompleted
                      ? const Icon(
                          AppIcons.check,
                          color: Colors.white,
                          size: 16,
                        )
                      : Text(
                          '$stepNumber',
                          style: textTheme.labelMedium?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: isCompleted
                          ? colorScheme.secondary.withValues(alpha: 0.5)
                          : colorScheme.outlineVariant,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          // Step content card
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
              child: Card(
                color: isCompleted
                    ? colorScheme.secondaryContainer.withValues(alpha: 0.45)
                    : null,
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onTap,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Step $stepNumber',
                                style: textTheme.labelMedium?.copyWith(
                                  color: isCompleted
                                      ? colorScheme.secondary
                                      : accent,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                instruction,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurface,
                                  height: 1.42,
                                  decoration: isCompleted
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          isCompleted
                              ? AppIcons.checkCircle
                              : AppIcons.play,
                          size: 19,
                          color: isCompleted
                              ? colorScheme.secondary
                              : colorScheme.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HowToPlayNotFoundView extends StatelessWidget {
  const _HowToPlayNotFoundView({required this.gameId});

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
        title: const Text('Guide Not Found'),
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
              Text('Guide not found', style: textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(
                'We could not find instructions for "$gameId".',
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
