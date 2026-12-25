import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/widgets/app_drawer.dart';
import '../../data/repositories/traditional_games_catalog.dart';
import 'models/interesting_facts_content.dart';

/// Showcases fascinating trivia and historical insights about India's
/// traditional games with a rotating "Did You Know?" spotlight card,
/// live search, and category filters.
class InterestingFactsScreen extends StatefulWidget {
  const InterestingFactsScreen({super.key});

  @override
  State<InterestingFactsScreen> createState() => _InterestingFactsScreenState();
}

class _InterestingFactsScreenState extends State<InterestingFactsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  FactCategory? _selectedCategory;
  int _spotlightIndex = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _nextSpotlight() {
    setState(() {
      _spotlightIndex =
          (_spotlightIndex + 1) % InterestingFactsCatalog.all.length;
    });
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() {
      _query = '';
      _selectedCategory = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final allFacts = InterestingFactsCatalog.all;
    final spotlight = allFacts[_spotlightIndex];
    final filteredFacts = InterestingFactsCatalog.filter(
      query: _query,
      category: _selectedCategory,
    );

    return Scaffold(
      drawer: const AppDrawer(currentRoute: AppRoutes.facts),
      appBar: AppBar(
        leading: Builder(
          builder: (drawerContext) => IconButton(
            tooltip: 'Open navigation menu',
            icon: const Icon(AppIcons.menu),
            onPressed: () => Scaffold.of(drawerContext).openDrawer(),
          ),
        ),
        title: const Text('Interesting Facts'),
        actions: [
          IconButton(
            tooltip: 'Next fact spotlight',
            icon: const Icon(AppIcons.shuffle),
            onPressed: _nextSpotlight,
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          // Rotating "Did You Know?" spotlight card
          _SpotlightFactCard(
            fact: spotlight,
            position: _spotlightIndex + 1,
            total: allFacts.length,
            onNext: _nextSpotlight,
          ),
          const SizedBox(height: 16),

          // Search bar
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search facts, eras, or game trivia...',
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
          const SizedBox(height: 12),

          // Category filter chips
          SizedBox(
            height: 42,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text('All (${allFacts.length})'),
                    selected: _selectedCategory == null,
                    onSelected: (_) => setState(() => _selectedCategory = null),
                  ),
                ),
                ...FactCategory.values.map((category) {
                  final label = switch (category) {
                    FactCategory.history => 'History',
                    FactCategory.globalImpact => 'Global Impact',
                    FactCategory.scienceAndSkill => 'Science & Skill',
                    FactCategory.culture => 'Culture',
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
          const SizedBox(height: 10),

          Row(
            children: [
              Text(
                'Showing ${filteredFacts.length} of ${allFacts.length} facts',
                style: textTheme.bodySmall,
              ),
              const Spacer(),
              if (_query.trim().isNotEmpty || _selectedCategory != null)
                TextButton(
                  onPressed: _clearFilters,
                  child: const Text('Reset'),
                ),
            ],
          ),
          const SizedBox(height: 8),

          if (filteredFacts.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      AppIcons.lightbulb,
                      size: 40,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'No matching facts found',
                      style: textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Try another keyword or clear your filters.',
                      style: textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: _clearFilters,
                      child: const Text('Show All Facts'),
                    ),
                  ],
                ),
              ),
            )
          else
            for (var i = 0; i < filteredFacts.length; i++) ...[
              if (i > 0) const SizedBox(height: 12),
              _FactCard(
                fact: filteredFacts[i],
                number: allFacts.indexOf(filteredFacts[i]) + 1,
              ),
            ],
        ],
      ),
    );
  }
}

class _SpotlightFactCard extends StatelessWidget {
  const _SpotlightFactCard({
    required this.fact,
    required this.position,
    required this.total,
    required this.onNext,
  });

  final GameFact fact;
  final int position;
  final int total;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = context.scorelyColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: tokens.orangeAccent.withValues(alpha: isDark ? 0.50 : 0.30),
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  const Color(0xFF472814),
                  const Color(0xFF2B2218),
                  const Color(0xFF1E3828),
                ]
              : [
                  const Color(0xFFFFE6CE),
                  const Color(0xFFFAF3E3),
                  const Color(0xFFD9F0E1),
                ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      AppIcons.lightbulb,
                      size: 14,
                      color: colorScheme.onPrimaryContainer,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'DID YOU KNOW? • $position/$total',
                      style: textTheme.labelSmall?.copyWith(
                        color: colorScheme.onPrimaryContainer,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Text(
                fact.eraLabel,
                style: textTheme.labelSmall?.copyWith(
                  color: tokens.greenAccent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(fact.title, style: textTheme.headlineSmall),
          const SizedBox(height: 6),
          Text(
            fact.fact,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.90),
              height: 1.44,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              FilledButton.icon(
                onPressed: onNext,
                icon: const Icon(AppIcons.shuffle, size: 17),
                label: const Text('Next Fact'),
              ),
              if (fact.relatedGameId != null) ...[
                const SizedBox(width: 10),
                TextButton(
                  onPressed: () => context.push(
                    AppRoutes.gameDetailsPath(fact.relatedGameId!),
                  ),
                  child: const Text('View Game'),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _FactCard extends StatelessWidget {
  const _FactCard({required this.fact, required this.number});

  final GameFact fact;
  final int number;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = Color(fact.accentHex);
    final relatedGame = fact.relatedGameId != null
        ? TraditionalGamesCatalog.byId(fact.relatedGameId!)
        : null;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(height: 5, width: double.infinity, color: accent),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: accent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '#${number.toString().padLeft(2, '0')}',
                        style: textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        fact.categoryLabel,
                        style: textTheme.labelSmall?.copyWith(color: accent),
                      ),
                    ),
                    const Spacer(),
                    Text(fact.eraLabel, style: textTheme.labelSmall),
                  ],
                ),
                const SizedBox(height: 10),
                Text(fact.title, style: textTheme.titleLarge),
                const SizedBox(height: 6),
                Text(
                  fact.fact,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface.withValues(alpha: 0.90),
                    height: 1.44,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: colorScheme.secondaryContainer
                        .withValues(alpha: isDark ? 0.50 : 0.65),
                    borderRadius: BorderRadius.circular(12),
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
                            AppIcons.history,
                            size: 16,
                            color: colorScheme.secondary,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Historical Context',
                            style: textTheme.labelMedium?.copyWith(
                              color: colorScheme.onSecondaryContainer,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        fact.historicalContext,
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                if (relatedGame != null) ...[
                  const SizedBox(height: 10),
                  ActionChip(
                    avatar: Icon(
                      AppIcons.forGameCategory(relatedGame.category),
                      size: 16,
                      color: accent,
                    ),
                    label: Text('Explore ${relatedGame.name}'),
                    onPressed: () => context.push(
                      AppRoutes.gameDetailsPath(relatedGame.id),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
