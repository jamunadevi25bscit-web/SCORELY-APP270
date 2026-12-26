import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/widgets/app_drawer.dart';
import '../../core/widgets/favourite_button.dart';
import '../../core/widgets/game_photo.dart';
import '../../core/widgets/scorely_logo.dart';
import '../../core/widgets/scorely_motion.dart';
import '../../data/models/traditional_game_model.dart';
import '../../data/repositories/traditional_games_catalog.dart';
import '../heritage/widgets/tamil_nadu_section.dart';

/// Main home screen featuring a warm welcome banner, live search bar,
/// featured traditional Indian games, Explore CTA, and navigation menu.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _query = '');
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isSearching = _query.trim().isNotEmpty;
    final featuredGames = TraditionalGamesCatalog.featured;
    final filteredGames = TraditionalGamesCatalog.search(_query);

    return Scaffold(
      drawer: const AppDrawer(currentRoute: AppRoutes.dashboard),
      appBar: AppBar(
        leading: Builder(
          builder: (drawerContext) => IconButton(
            tooltip: 'Open navigation menu',
            icon: const Icon(AppIcons.menu),
            onPressed: () => Scaffold.of(drawerContext).openDrawer(),
          ),
        ),
        title: const ScorelyLogo(size: 34, showWordmark: true),
        actions: [
          IconButton(
            tooltip: 'Search games',
            icon: const Icon(AppIcons.search),
            onPressed: () => context.push(AppRoutes.search),
          ),
          IconButton(
            tooltip: 'Explore games',
            icon: Icon(AppIcons.explore, color: colorScheme.primary),
            onPressed: () => context.go(AppRoutes.games),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          _WelcomeHeroCard(
            onExplorePressed: () => context.go(AppRoutes.games),
          ),
          const SizedBox(height: 16),
          _SearchBarField(
            controller: _searchController,
            hasQuery: isSearching,
            onChanged: (value) => setState(() => _query = value),
            onClear: _clearSearch,
          ),
          const SizedBox(height: 18),
          if (!isSearching) ...[
            const _HeritageQuickStats(),
            const SizedBox(height: 16),
            Card(
              color: colorScheme.secondaryContainer.withValues(alpha: 0.72),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: colorScheme.secondary.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    AppIcons.heritage,
                    color: colorScheme.secondary,
                  ),
                ),
                title: Text(
                  'Cultural Heritage',
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSecondaryContainer,
                  ),
                ),
                subtitle: Text(
                  'Explore history, festivals & why these games matter',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSecondaryContainer,
                  ),
                ),
                trailing: Icon(
                  AppIcons.arrowForward,
                  color: colorScheme.onSecondaryContainer,
                  size: 18,
                ),
                onTap: () => context.push(AppRoutes.heritage),
              ),
            ),
            const SizedBox(height: 16),
            const TamilNaduGamesSection(),
            const SizedBox(height: 16),
            Card(
              color: colorScheme.primaryContainer.withValues(alpha: 0.72),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(AppIcons.quiz, color: colorScheme.primary),
                ),
                title: Text(
                  'Traditional Games Quiz',
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.onPrimaryContainer,
                  ),
                ),
                subtitle: Text(
                  '12 multiple-choice questions • Test your heritage knowledge',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onPrimaryContainer,
                  ),
                ),
                trailing: Icon(
                  AppIcons.arrowForward,
                  color: colorScheme.onPrimaryContainer,
                  size: 18,
                ),
                onTap: () => context.go(AppRoutes.quiz),
              ),
            ),
            const SizedBox(height: 24),
            _SectionHeader(
              title: 'Featured Games',
              subtitle: 'Timeless classics from across India',
              actionLabel: 'See all',
              onAction: () => context.go(AppRoutes.games),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 232,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: featuredGames.length,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final game = featuredGames[index];
                  return _FeaturedGameCard(
                    game: game,
                    onTap: () => context.push(
                      AppRoutes.gameDetailsPath(game.id),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            _SectionHeader(
              title: 'Popular Classics',
              subtitle: 'Tap any game to explore its story',
              actionLabel: 'Explore',
              onAction: () => context.go(AppRoutes.games),
            ),
            const SizedBox(height: 12),
            ...TraditionalGamesCatalog.all
                .where((g) => !g.isFeatured)
                .map(
                  (game) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _GameListTileCard(
                      game: game,
                      onTap: () => context.push(
                        AppRoutes.gameDetailsPath(game.id),
                      ),
                    ),
                  ),
                ),
          ] else ...[
            _SectionHeader(
              title: 'Search Results',
              subtitle:
                  '${filteredGames.length} game${filteredGames.length == 1 ? '' : 's'} matching "$_query"',
              actionLabel: 'Clear',
              onAction: _clearSearch,
            ),
            const SizedBox(height: 12),
            if (filteredGames.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Icon(
                        AppIcons.search,
                        size: 40,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'No traditional games found',
                        style: textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Try searching for Pallanguzhi, Lagori, Silambam, or Tamil Nadu.',
                        style: textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            else
              ...filteredGames.map(
                (game) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _GameListTileCard(
                    game: game,
                    onTap: () => context.push(
                      AppRoutes.gameDetailsPath(game.id),
                    ),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _WelcomeHeroCard extends StatelessWidget {
  const _WelcomeHeroCard({required this.onExplorePressed});

  final VoidCallback onExplorePressed;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = context.scorelyColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return StaggeredEntrance(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: tokens.orangeAccent.withValues(alpha: isDark ? 0.45 : 0.28),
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
        child: HeritageBannerPattern(
          accentColor: tokens.orangeAccent,
          secondaryColor: tokens.greenAccent,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: colorScheme.secondaryContainer,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'NAMASTE • HERITAGE HUB',
                              style: textTheme.labelSmall?.copyWith(
                                color: colorScheme.onSecondaryContainer,
                                letterSpacing: 0.7,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Welcome to ${AppConstants.appName}',
                            style: textTheme.headlineMedium?.copyWith(
                              color: colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            AppConstants.appTagline,
                            style: textTheme.titleSmall?.copyWith(
                              color: tokens.greenAccent,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    const ScorelyLogo(size: 72),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  'Explore classic Indian board, dice, and outdoor games, learn their rules, and keep timeless heritage alive.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface.withValues(alpha: 0.85),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: onExplorePressed,
                  icon: const Icon(AppIcons.explore, size: 20),
                  label: const Text('Explore Games'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SearchBarField extends StatelessWidget {
  const _SearchBarField({
    required this.controller,
    required this.hasQuery,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final bool hasQuery;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: 'Search games, regions, or categories...',
        prefixIcon: const Icon(AppIcons.search),
        suffixIcon: hasQuery
            ? IconButton(
                tooltip: 'Clear search',
                icon: const Icon(AppIcons.close),
                onPressed: onClear,
              )
            : null,
      ),
    );
  }
}

class _HeritageQuickStats extends StatelessWidget {
  const _HeritageQuickStats();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Expanded(
          child: _StatPill(
            icon: AppIcons.boardGame,
            value: '${TraditionalGamesCatalog.all.length}',
            label: 'Classic Games',
            color: colorScheme.primary,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatPill(
            icon: AppIcons.location,
            value: '5+',
            label: 'Regions',
            color: colorScheme.secondary,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatPill(
            icon: AppIcons.grade,
            value: '${TraditionalGamesCatalog.featured.length}',
            label: 'Featured',
            color: colorScheme.tertiary,
          ),
        ),
      ],
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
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
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 6),
            Text(value, style: textTheme.titleLarge),
            const SizedBox(height: 2),
            Text(
              label,
              style: textTheme.labelSmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: textTheme.headlineSmall),
              const SizedBox(height: 2),
              Text(subtitle, style: textTheme.bodySmall),
            ],
          ),
        ),
        TextButton(
          onPressed: onAction,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(actionLabel),
              const SizedBox(width: 4),
              const Icon(AppIcons.arrowForward, size: 16),
            ],
          ),
        ),
      ],
    );
  }
}

class _FeaturedGameCard extends StatelessWidget {
  const _FeaturedGameCard({required this.game, required this.onTap});

  final TraditionalGame game;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final accent = Color(game.accentHex);

    return SizedBox(
      width: 212,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 102,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    GamePhoto(game: game, fallbackIconSize: 32),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0x4D000000), Color(0x00000000)],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 6,
                      right: 6,
                      child: Material(
                        color: Colors.black.withValues(alpha: 0.42),
                        shape: const CircleBorder(),
                        child: FavouriteButton(
                          gameId: game.id,
                          gameName: game.name,
                          activeColor: Colors.redAccent.shade100,
                          inactiveColor: Colors.white,
                          size: 17,
                          compact: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 3,
                width: double.infinity,
                color: accent,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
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
                        game.origin,
                        style: textTheme.bodySmall?.copyWith(color: accent),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Spacer(),
                      Text(
                        game.summary,
                        style: textTheme.bodySmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(
                            AppIcons.players,
                            size: 14,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 4),
                          Text(game.playersLabel, style: textTheme.labelSmall),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GameListTileCard extends StatelessWidget {
  const _GameListTileCard({required this.game, required this.onTap});

  final TraditionalGame game;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              GamePhoto(
                game: game,
                width: 60,
                height: 60,
                borderRadius: BorderRadius.circular(14),
                fallbackIconSize: 24,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(game.name, style: textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      '${game.origin} • ${game.categoryLabel} • ${game.playersLabel}',
                      style: textTheme.bodySmall,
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
        ),
      ),
    );
  }
}
