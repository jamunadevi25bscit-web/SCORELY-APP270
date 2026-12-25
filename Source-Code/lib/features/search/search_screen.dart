import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_icons.dart';
import '../../core/widgets/favourite_button.dart';
import '../../data/models/traditional_game_model.dart';
import '../../data/repositories/traditional_games_catalog.dart';
import '../../providers/app_providers.dart';

/// Dedicated interactive search screen to find traditional Indian games by
/// name (including alternate regional and Tamil names) with persisted history.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key, this.initialQuery = ''});

  final String initialQuery;

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  static const List<String> _popularSuggestions = [
    'Pallanguzhi',
    'Kabaddi',
    'Lagori',
    'Paramapadham',
    'Dayakattai',
    'Silambam',
  ];

  late final TextEditingController _controller;
  late String _query;

  @override
  void initState() {
    super.initState();
    _query = widget.initialQuery;
    _controller = TextEditingController(text: widget.initialQuery);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _applyQuery(String value, {bool saveToHistory = false}) {
    _controller.value = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );
    setState(() => _query = value);
    if (saveToHistory && value.trim().isNotEmpty) {
      ref.read(recentSearchesProvider.notifier).add(value);
    }
  }

  void _clearQuery() {
    _controller.clear();
    setState(() => _query = '');
  }

  void _openGame(TraditionalGame game) {
    final trimmed = _query.trim();
    if (trimmed.isNotEmpty) {
      ref.read(recentSearchesProvider.notifier).add(game.name);
    }
    context.push(AppRoutes.gameDetailsPath(game.id));
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final recentSearches = ref.watch(recentSearchesProvider);
    final isSearching = _query.trim().isNotEmpty;
    final results = TraditionalGamesCatalog.searchByName(_query);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(AppIcons.arrowBack),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.dashboard);
            }
          },
        ),
        title: const Text('Search Games'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: TextField(
              controller: _controller,
              autofocus: true,
              textInputAction: TextInputAction.search,
              onChanged: (value) => setState(() => _query = value),
              onSubmitted: (value) {
                if (value.trim().isNotEmpty) {
                  ref.read(recentSearchesProvider.notifier).add(value);
                }
              },
              decoration: InputDecoration(
                hintText: 'Search by game name (e.g., Pallanguzhi)...',
                prefixIcon: const Icon(AppIcons.search),
                suffixIcon: isSearching
                    ? IconButton(
                        tooltip: 'Clear search',
                        icon: const Icon(AppIcons.close),
                        onPressed: _clearQuery,
                      )
                    : null,
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
              children: [
                if (!isSearching) ...[
                  if (recentSearches.isNotEmpty) ...[
                    Row(
                      children: [
                        Text('Recent Searches', style: textTheme.titleMedium),
                        const Spacer(),
                        TextButton(
                          onPressed: () =>
                              ref.read(recentSearchesProvider.notifier).clear(),
                          child: const Text('Clear all'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: recentSearches
                          .map(
                            (term) => InputChip(
                              avatar: const Icon(AppIcons.history, size: 16),
                              label: Text(term),
                              onPressed: () => _applyQuery(term),
                              onDeleted: () => ref
                                  .read(recentSearchesProvider.notifier)
                                  .remove(term),
                            ),
                          )
                          .toList(growable: false),
                    ),
                    const SizedBox(height: 20),
                  ],
                  Text('Popular Game Names', style: textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _popularSuggestions
                        .map(
                          (name) => ActionChip(
                            avatar: const Icon(AppIcons.search, size: 15),
                            label: Text(name),
                            onPressed: () =>
                                _applyQuery(name, saveToHistory: true),
                          ),
                        )
                        .toList(growable: false),
                  ),
                  const SizedBox(height: 22),
                  Text(
                    'All Traditional Games (${results.length})',
                    style: textTheme.titleMedium,
                  ),
                  const SizedBox(height: 10),
                ] else ...[
                  Row(
                    children: [
                      Text(
                        '${results.length} match${results.length == 1 ? '' : 'es'} for "${_query.trim()}"',
                        style: textTheme.bodySmall,
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: _clearQuery,
                        child: const Text('Reset'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                ],
                if (results.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Icon(
                            AppIcons.search,
                            size: 44,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'No games matched "${_query.trim()}"',
                            style: textTheme.titleMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Try a game name like Pallanguzhi, Lagori, Dayakattai, or alternate names like Seven Stones or Snakes and Ladders.',
                            style: textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 14),
                          OutlinedButton(
                            onPressed: _clearQuery,
                            child: const Text('Show All 10 Games'),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  for (var i = 0; i < results.length; i++) ...[
                    if (i > 0) const SizedBox(height: 10),
                    _SearchResultCard(
                      game: results[i],
                      query: _query.trim(),
                      onTap: () => _openGame(results[i]),
                      onHowToPlay: () {
                        if (_query.trim().isNotEmpty) {
                          ref
                              .read(recentSearchesProvider.notifier)
                              .add(results[i].name);
                        }
                        context.push(AppRoutes.howToPlayPath(results[i].id));
                      },
                      onRules: () {
                        if (_query.trim().isNotEmpty) {
                          ref
                              .read(recentSearchesProvider.notifier)
                              .add(results[i].name);
                        }
                        context.push(AppRoutes.rulesForGamePath(results[i].id));
                      },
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

class _SearchResultCard extends StatelessWidget {
  const _SearchResultCard({
    required this.game,
    required this.query,
    required this.onTap,
    required this.onHowToPlay,
    required this.onRules,
  });

  final TraditionalGame game;
  final String query;
  final VoidCallback onTap;
  final VoidCallback onHowToPlay;
  final VoidCallback onRules;

  String? _matchedAlias() {
    if (query.isEmpty) return null;
    final lowerQuery = query.toLowerCase();
    if (game.name.toLowerCase().contains(lowerQuery)) return null;
    for (final alias in TraditionalGamesCatalog.aliasesFor(game.id)) {
      if (alias.toLowerCase().contains(lowerQuery)) return alias;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final accent = Color(game.accentHex);
    final aliasMatch = _matchedAlias();

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.14),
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
                        _HighlightedGameName(
                          name: game.name,
                          query: query,
                          style: textTheme.titleMedium,
                          highlightColor: colorScheme.primaryContainer,
                          highlightTextColor: colorScheme.onPrimaryContainer,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${game.origin} • ${game.categoryLabel} • ${game.playersLabel}',
                          style: textTheme.bodySmall?.copyWith(color: accent),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  FavouriteButton(
                    gameId: game.id,
                    gameName: game.name,
                    size: 20,
                    compact: true,
                  ),
                  Icon(
                    AppIcons.arrowForward,
                    size: 18,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
              if (aliasMatch != null) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Also known as: $aliasMatch',
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 8),
              Text(
                game.summary,
                style: textTheme.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  TextButton.icon(
                    onPressed: onHowToPlay,
                    icon: const Icon(AppIcons.howToPlay, size: 15),
                    label: const Text('How to Play'),
                    style: TextButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                  ),
                  const SizedBox(width: 4),
                  TextButton.icon(
                    onPressed: onRules,
                    icon: const Icon(AppIcons.rules, size: 15),
                    label: const Text('Rules'),
                    style: TextButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HighlightedGameName extends StatelessWidget {
  const _HighlightedGameName({
    required this.name,
    required this.query,
    required this.style,
    required this.highlightColor,
    required this.highlightTextColor,
  });

  final String name;
  final String query;
  final TextStyle? style;
  final Color highlightColor;
  final Color highlightTextColor;

  @override
  Widget build(BuildContext context) {
    if (query.isEmpty) {
      return Text(name, style: style);
    }

    final lowerName = name.toLowerCase();
    final lowerQuery = query.toLowerCase();
    final matchIndex = lowerName.indexOf(lowerQuery);
    if (matchIndex < 0) {
      return Text(name, style: style);
    }

    final endIndex = matchIndex + query.length;
    return Text.rich(
      TextSpan(
        style: style,
        children: [
          if (matchIndex > 0) TextSpan(text: name.substring(0, matchIndex)),
          TextSpan(
            text: name.substring(matchIndex, endIndex),
            style: style?.copyWith(
              backgroundColor: highlightColor,
              color: highlightTextColor,
              fontWeight: FontWeight.w800,
            ),
          ),
          if (endIndex < name.length) TextSpan(text: name.substring(endIndex)),
        ],
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
