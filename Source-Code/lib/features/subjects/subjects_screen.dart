import 'package:material_ui/material_ui.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_icons.dart';
import '../../core/widgets/app_drawer.dart';
import '../../data/repositories/traditional_games_catalog.dart';
import '../home/widgets/game_details_sheet.dart';

/// Explore screen listing all curated traditional Indian games.
class SubjectsScreen extends StatelessWidget {
  const SubjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final games = TraditionalGamesCatalog.all;

    return Scaffold(
      drawer: const AppDrawer(currentRoute: AppRoutes.subjects),
      appBar: AppBar(title: const Text('Explore Games')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: games.length,
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final game = games[index];
          final accent = Color(game.accentHex);

          return Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 6,
              ),
              leading: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  AppIcons.forGameCategory(game.category),
                  color: accent,
                ),
              ),
              title: Text(game.name, style: textTheme.titleMedium),
              subtitle: Text(
                '${game.origin} • ${game.categoryLabel} • ${game.playersLabel}',
                style: textTheme.bodySmall,
              ),
              trailing: Icon(
                AppIcons.arrowForward,
                size: 18,
                color: colorScheme.onSurfaceVariant,
              ),
              onTap: () => showGameDetailsSheet(context, game),
            ),
          );
        },
      ),
    );
  }
}
