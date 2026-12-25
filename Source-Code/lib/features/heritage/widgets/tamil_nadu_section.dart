import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_icons.dart';
import '../../../data/repositories/traditional_games_catalog.dart';
import '../models/tamil_nadu_games_content.dart';

/// Compact highlight section showcasing Tamil Nadu's traditional games
/// for embedding in the Home screen and Cultural Heritage screen.
class TamilNaduGamesSection extends StatelessWidget {
  const TamilNaduGamesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = context.scorelyColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: tokens.orangeAccent.withValues(alpha: isDark ? 0.50 : 0.32),
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  const Color(0xFF3E2212),
                  const Color(0xFF281A12),
                ]
              : [
                  const Color(0xFFFFEFE0),
                  const Color(0xFFFAF3E3),
                ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: tokens.orangeAccent.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  AppIcons.heritage,
                  color: tokens.orangeAccent,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tamil Nadu Spotlight',
                      style: textTheme.titleLarge,
                    ),
                    Text(
                      '${TamilNaduGamesContent.spotlights.length} signature heritage games',
                      style: textTheme.bodySmall?.copyWith(
                        color: tokens.orangeAccent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Rooted in Sangam poetry, temple carvings, and Pongal courtyards, Tamil Nadu’s traditional games preserve mathematical skill, craft, and joyful community play.',
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.85),
              height: 1.42,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: TamilNaduGamesContent.spotlights.map((spotlight) {
              final game = TraditionalGamesCatalog.byId(spotlight.gameId);
              if (game == null) return const SizedBox.shrink();
              final accent = Color(game.accentHex);
              return ActionChip(
                avatar: Icon(
                  AppIcons.forGameCategory(game.category),
                  size: 16,
                  color: accent,
                ),
                label: Text(game.name),
                onPressed: () =>
                    context.push(AppRoutes.gameDetailsPath(game.id)),
              );
            }).toList(growable: false),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton.tonalIcon(
              onPressed: () => context.push(AppRoutes.tamilNaduGames),
              icon: const Icon(AppIcons.arrowForward, size: 17),
              iconAlignment: IconAlignment.end,
              label: const Text('Explore Tamil Nadu Heritage'),
            ),
          ),
        ],
      ),
    );
  }
}
