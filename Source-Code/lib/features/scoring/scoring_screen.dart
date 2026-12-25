import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_icons.dart';
import '../../core/widgets/app_drawer.dart';
import '../../data/models/traditional_game_model.dart';
import '../../data/repositories/traditional_games_catalog.dart';
import 'models/calculator_config.dart';

/// Displays scoring methods, point calculations, and winning conditions
/// for all 10 traditional Indian games.
class ScoringScreen extends StatefulWidget {
  const ScoringScreen({super.key, this.initialGameId});

  /// Optional game ID to pre-expand when arriving from a game details screen.
  final String? initialGameId;

  @override
  State<ScoringScreen> createState() => _ScoringScreenState();
}

class _ScoringScreenState extends State<ScoringScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _expandedIds = <String>{};
  String _query = '';
  GameCategory? _selectedCategory;

  @override
  void initState() {
    super.initState();
    final initialId = widget.initialGameId;
    if (initialId != null && TraditionalGamesCatalog.byId(initialId) != null) {
      _expandedIds.add(initialId);
    } else if (TraditionalGamesCatalog.all.isNotEmpty) {
      _expandedIds.add(TraditionalGamesCatalog.all.first.id);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() {
      _query = '';
      _selectedCategory = null;
    });
  }

  void _toggleExpanded(String gameId) {
    setState(() {
      if (!_expandedIds.add(gameId)) {
        _expandedIds.remove(gameId);
      }
    });
  }

  void _toggleAll(List<TraditionalGame> games) {
    setState(() {
      final allExpanded =
          games.isNotEmpty && games.every((g) => _expandedIds.contains(g.id));
      if (allExpanded) {
        _expandedIds.clear();
      } else {
        _expandedIds.addAll(games.map((g) => g.id));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final allGames = TraditionalGamesCatalog.all;
    final filteredGames = TraditionalGamesCatalog.filter(
      query: _query,
      category: _selectedCategory,
    );
    final allExpanded = filteredGames.isNotEmpty &&
        filteredGames.every((g) => _expandedIds.contains(g.id));

    return Scaffold(
      drawer: const AppDrawer(currentRoute: AppRoutes.scoring),
      appBar: AppBar(
        leading: widget.initialGameId != null
            ? IconButton(
                tooltip: 'Back',
                icon: const Icon(AppIcons.arrowBack),
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.go(AppRoutes.games);
                  }
                },
              )
            : Builder(
                builder: (drawerContext) => IconButton(
                  tooltip: 'Open navigation menu',
                  icon: const Icon(AppIcons.menu),
                  onPressed: () => Scaffold.of(drawerContext).openDrawer(),
                ),
              ),
        title: const Text('Scoring Guide'),
        actions: [
          IconButton(
            tooltip: allExpanded ? 'Collapse all' : 'Expand all',
            icon: Icon(
              allExpanded ? AppIcons.collapseAll : AppIcons.expandAll,
            ),
            onPressed: () => _toggleAll(filteredGames),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Search scoring, points, or winning rules...',
                prefixIcon: const Icon(AppIcons.search),
                suffixIcon: _query.trim().isNotEmpty
                    ? IconButton(
                        tooltip: 'Clear search',
                        icon: const Icon(AppIcons.close),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      )
                    : null,
              ),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text('All (${allGames.length})'),
                    selected: _selectedCategory == null,
                    onSelected: (_) => setState(() => _selectedCategory = null),
                  ),
                ),
                ...GameCategory.values.map((category) {
                  final label = switch (category) {
                    GameCategory.board => 'Board',
                    GameCategory.outdoor => 'Outdoor',
                    GameCategory.strategy => 'Strategy',
                    GameCategory.dice => 'Dice',
                    GameCategory.skill => 'Skill',
                    GameCategory.martialArt => 'Martial Art',
                  };
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(label),
                      selected: _selectedCategory == category,
                      onSelected: (selected) {
                        setState(() {
                          _selectedCategory = selected ? category : null;
                        });
                      },
                    ),
                  );
                }),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
            child: Row(
              children: [
                Text(
                  'Showing scoring for ${filteredGames.length} of ${allGames.length} games',
                  style: textTheme.bodySmall,
                ),
                const Spacer(),
                if (_query.trim().isNotEmpty || _selectedCategory != null)
                  TextButton(
                    onPressed: _clearFilters,
                    child: const Text('Reset'),
                  )
                else
                  TextButton.icon(
                    onPressed: () => context.push(AppRoutes.scoreCalculator),
                    icon: const Icon(AppIcons.calculate, size: 16),
                    label: const Text('Calculator'),
                    style: TextButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: filteredGames.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            AppIcons.scoring,
                            size: 44,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'No matching scoring guides',
                            style: textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Try another keyword or reset your filters.',
                            style: textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          OutlinedButton(
                            onPressed: _clearFilters,
                            child: const Text('Show All 10 Games'),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                    itemCount: filteredGames.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final game = filteredGames[index];
                      final catalogNumber = allGames.indexOf(game) + 1;
                      final isExpanded = _expandedIds.contains(game.id);

                      final hasCalculator =
                          ScoreCalculatorConfigs.byGameId(game.id) != null;

                      return _GameScoringCard(
                        game: game,
                        number: catalogNumber,
                        isExpanded: isExpanded,
                        hasCalculator: hasCalculator,
                        onToggle: () => _toggleExpanded(game.id),
                        onOpenDetails: () => context.push(
                          AppRoutes.gameDetailsPath(game.id),
                        ),
                        onOpenRules: () => context.push(
                          AppRoutes.rulesForGamePath(game.id),
                        ),
                        onOpenCalculator: hasCalculator
                            ? () => context.push(
                                  AppRoutes.scoreCalculatorForGamePath(game.id),
                                )
                            : null,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _GameScoringCard extends StatelessWidget {
  const _GameScoringCard({
    required this.game,
    required this.number,
    required this.isExpanded,
    required this.hasCalculator,
    required this.onToggle,
    required this.onOpenDetails,
    required this.onOpenRules,
    this.onOpenCalculator,
  });

  final TraditionalGame game;
  final int number;
  final bool isExpanded;
  final bool hasCalculator;
  final VoidCallback onToggle;
  final VoidCallback onOpenDetails;
  final VoidCallback onOpenRules;
  final VoidCallback? onOpenCalculator;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = Color(game.accentHex);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(height: 5, width: double.infinity, color: accent),
          InkWell(
            onTap: onToggle,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Icon(
                          AppIcons.forGameCategory(game.category),
                          color: accent,
                          size: 24,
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
                          style: textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${game.origin} • ${game.pointCalculations.length} scoring rules',
                          style: textTheme.bodySmall?.copyWith(color: accent),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Scoring Method
                  Row(
                    children: [
                      Icon(AppIcons.scoring, size: 18, color: accent),
                      const SizedBox(width: 7),
                      Text(
                        'Scoring Method',
                        style: textTheme.titleSmall?.copyWith(color: accent),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    game.scoringMethod,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface,
                      height: 1.42,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Point Calculations breakdown table
                  Row(
                    children: [
                      Icon(
                        AppIcons.calculate,
                        size: 18,
                        color: colorScheme.tertiary,
                      ),
                      const SizedBox(width: 7),
                      Text(
                        'Point Calculations',
                        style: textTheme.titleSmall?.copyWith(
                          color: colorScheme.tertiary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  for (var i = 0; i < game.pointCalculations.length; i++) ...[
                    if (i > 0) const SizedBox(height: 8),
                    _PointRow(
                      item: game.pointCalculations[i],
                      accent: accent,
                    ),
                  ],
                  const SizedBox(height: 14),

                  // Winning Condition callout
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colorScheme.secondaryContainer
                          .withValues(alpha: isDark ? 0.50 : 0.65),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: colorScheme.secondary.withValues(alpha: 0.28),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          AppIcons.trophy,
                          size: 20,
                          color: colorScheme.secondary,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Winning Condition',
                                style: textTheme.titleSmall?.copyWith(
                                  color: colorScheme.onSecondaryContainer,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                game.winningRule,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSecondaryContainer,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  if (hasCalculator && onOpenCalculator != null) ...[
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.tonalIcon(
                        onPressed: onOpenCalculator,
                        icon: const Icon(AppIcons.calculate, size: 18),
                        label: Text('Calculate ${game.name} Score'),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: onOpenDetails,
                          icon: const Icon(AppIcons.info, size: 17),
                          label: const Text('Details'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: onOpenRules,
                          icon: const Icon(AppIcons.rules, size: 17),
                          label: const Text('Rules'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PointRow extends StatelessWidget {
  const _PointRow({required this.item, required this.accent});

  final ScoringItem item;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.event,
                  style: textTheme.titleSmall?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.note,
                  style: textTheme.bodySmall?.copyWith(height: 1.35),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: accent.withValues(alpha: 0.3)),
            ),
            child: Text(
              item.value,
              style: textTheme.labelSmall?.copyWith(
                color: accent,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
