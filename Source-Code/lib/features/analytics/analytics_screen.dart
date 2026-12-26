import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/widgets/app_drawer.dart';
import '../../core/widgets/scorely_motion.dart';
import '../../data/models/traditional_game_model.dart';
import '../../data/repositories/traditional_games_catalog.dart';
import '../../providers/app_providers.dart';
import '../quiz/models/quiz_questions.dart';

/// Live insights and analytics dashboard summarizing the SCORELY catalog,
/// indoor vs outdoor distribution, saved favourites, and quiz performance.
class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favouriteIds = ref.watch(favouriteGamesProvider);
    final bestQuizScore = ref.watch(bestQuizScoreProvider);
    final quizHistory = ref.watch(quizHistoryProvider);

    final allGames = TraditionalGamesCatalog.all;
    final indoorCount = TraditionalGamesCatalog.indoor.length;
    final outdoorCount = TraditionalGamesCatalog.outdoor.length;
    final totalQuestions = TraditionalGamesQuizBank.all.length;
    final avgAccuracy = quizHistory.isNotEmpty
        ? quizHistory.map((e) => e.percentage).reduce((a, b) => a + b) /
            quizHistory.length
        : 0.0;

    final categoryCounts = <GameCategory, int>{};
    for (final cat in GameCategory.values) {
      categoryCounts[cat] = allGames.where((g) => g.category == cat).length;
    }

    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = context.scorelyColors;

    return Scaffold(
      drawer: const AppDrawer(currentRoute: AppRoutes.analytics),
      appBar: AppBar(
        leading: Navigator.of(context).canPop()
            ? IconButton(
                tooltip: 'Back',
                icon: const Icon(AppIcons.arrowBack),
                onPressed: () => Navigator.of(context).pop(),
              )
            : Builder(
                builder: (drawerContext) => IconButton(
                  tooltip: 'Open navigation menu',
                  icon: const Icon(AppIcons.menu),
                  onPressed: () => Scaffold.of(drawerContext).openDrawer(),
                ),
              ),
        title: const Text('Insights & Analytics'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          StaggeredEntrance(
            child: Row(
              children: [
                Expanded(
                  child: _SummaryStatTile(
                    icon: AppIcons.boardGame,
                    value: '${allGames.length}',
                    label: 'Games',
                    color: tokens.orangeAccent,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _SummaryStatTile(
                    icon: AppIcons.favourite,
                    value: '${favouriteIds.length}',
                    label: 'Favourites',
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _SummaryStatTile(
                    icon: AppIcons.trophy,
                    value: bestQuizScore > 0
                        ? '$bestQuizScore/$totalQuestions'
                        : '--',
                    label: 'Best Quiz',
                    color: tokens.greenAccent,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Indoor vs Outdoor Pie Chart
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Indoor vs Outdoor Games', style: textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    'Distribution across all ${allGames.length} traditional games',
                    style: textTheme.bodySmall,
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 180,
                    child: Row(
                      children: [
                        Expanded(
                          child: PieChart(
                            PieChartData(
                              sectionsSpace: 3,
                              centerSpaceRadius: 34,
                              sections: [
                                PieChartSectionData(
                                  value: indoorCount.toDouble(),
                                  title: '$indoorCount',
                                  radius: 52,
                                  color: tokens.orangeAccent,
                                  titleStyle: textTheme.titleSmall?.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                                PieChartSectionData(
                                  value: outdoorCount.toDouble(),
                                  title: '$outdoorCount',
                                  radius: 52,
                                  color: tokens.greenAccent,
                                  titleStyle: textTheme.titleSmall?.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _LegendDot(
                              color: tokens.orangeAccent,
                              label: 'Indoor ($indoorCount)',
                            ),
                            const SizedBox(height: 10),
                            _LegendDot(
                              color: tokens.greenAccent,
                              label: 'Outdoor ($outdoorCount)',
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
          const SizedBox(height: 16),

          // Category Breakdown
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Games by Category', style: textTheme.titleMedium),
                  const SizedBox(height: 12),
                  for (final entry in categoryCounts.entries) ...[
                    _CategoryBarRow(
                      label: switch (entry.key) {
                        GameCategory.board => 'Board',
                        GameCategory.outdoor => 'Outdoor',
                        GameCategory.strategy => 'Strategy',
                        GameCategory.dice => 'Dice',
                        GameCategory.skill => 'Skill',
                        GameCategory.martialArt => 'Martial Art',
                      },
                      count: entry.value,
                      maxCount: allGames.length,
                      color: entry.key == GameCategory.outdoor
                          ? tokens.greenAccent
                          : tokens.orangeAccent,
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Quiz Accuracy Trend
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Quiz Performance',
                          style: textTheme.titleMedium,
                        ),
                      ),
                      Text(
                        '${avgAccuracy.round()}% avg',
                        style: textTheme.labelMedium?.copyWith(
                          color: colorScheme.secondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    quizHistory.isEmpty
                        ? 'Complete quizzes to see your accuracy trend across attempts.'
                        : '${quizHistory.length} attempt${quizHistory.length == 1 ? '' : 's'} logged locally.',
                    style: textTheme.bodySmall,
                  ),
                  const SizedBox(height: 12),
                  if (quizHistory.isNotEmpty) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: (avgAccuracy / 100).clamp(0.0, 1.0),
                        minHeight: 8,
                        color: tokens.greenAccent,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () => context.go(AppRoutes.quiz),
                          icon: const Icon(AppIcons.quiz, size: 18),
                          label: const Text('Take Quiz'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () =>
                              context.push(AppRoutes.scoreCalculator),
                          icon: const Icon(AppIcons.calculate, size: 18),
                          label: const Text('Calculator'),
                        ),
                      ),
                    ],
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

class _SummaryStatTile extends StatelessWidget {
  const _SummaryStatTile({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 6),
            Text(value, style: textTheme.titleLarge),
            const SizedBox(height: 2),
            Text(label, style: textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}

class _CategoryBarRow extends StatelessWidget {
  const _CategoryBarRow({
    required this.label,
    required this.count,
    required this.maxCount,
    required this.color,
  });

  final String label;
  final int count;
  final int maxCount;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final ratio = maxCount > 0 ? count / maxCount : 0.0;

    return Row(
      children: [
        SizedBox(
          width: 84,
          child: Text(label, style: textTheme.bodySmall),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 8,
              color: color,
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 24,
          child: Text(
            '$count',
            style: textTheme.labelMedium,
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}
