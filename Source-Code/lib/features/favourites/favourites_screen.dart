import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_icons.dart';
import '../../core/widgets/app_drawer.dart';
import '../../data/repositories/traditional_games_catalog.dart';
import '../../providers/app_providers.dart';
import '../games/widgets/game_card.dart';

/// Displays the user's saved favourite traditional Indian games persisted
/// locally via [SharedPreferences].
class FavouritesScreen extends ConsumerWidget {
  const FavouritesScreen({super.key});

  Future<void> _confirmClearAll(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Clear Favourite Games?'),
        content: const Text(
          'This will remove all saved favourite games from local storage.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(favouriteGamesProvider.notifier).clear();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favouriteIds = ref.watch(favouriteGamesProvider);
    final allGames = TraditionalGamesCatalog.all;
    final favouriteGames = allGames
        .where((game) => favouriteIds.contains(game.id))
        .toList(growable: false);

    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      drawer: const AppDrawer(currentRoute: AppRoutes.favourites),
      appBar: AppBar(
        leading: Builder(
          builder: (drawerContext) => IconButton(
            tooltip: 'Open navigation menu',
            icon: const Icon(AppIcons.menu),
            onPressed: () => Scaffold.of(drawerContext).openDrawer(),
          ),
        ),
        title: Text(
          favouriteGames.isEmpty
              ? 'Favourite Games'
              : 'Favourites (${favouriteGames.length})',
        ),
        actions: [
          if (favouriteGames.isNotEmpty)
            IconButton(
              tooltip: 'Clear all favourites',
              icon: const Icon(AppIcons.delete),
              onPressed: () => _confirmClearAll(context, ref),
            ),
        ],
      ),
      body: favouriteGames.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        AppIcons.favouriteOutlined,
                        size: 38,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No favourite games yet',
                      style: textTheme.titleLarge,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Tap the heart icon on any game card to save your favourites offline.',
                      style: textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: () => context.go(AppRoutes.games),
                      icon: const Icon(AppIcons.explore, size: 19),
                      label: const Text('Explore Games'),
                    ),
                  ],
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              itemCount: favouriteGames.length,
              separatorBuilder: (context, index) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final game = favouriteGames[index];
                final catalogNumber = allGames.indexOf(game) + 1;
                return GameCard(
                  game: game,
                  number: catalogNumber,
                  onTap: () =>
                      context.push(AppRoutes.gameDetailsPath(game.id)),
                  onHowToPlay: () =>
                      context.push(AppRoutes.howToPlayPath(game.id)),
                );
              },
            ),
    );
  }
}
