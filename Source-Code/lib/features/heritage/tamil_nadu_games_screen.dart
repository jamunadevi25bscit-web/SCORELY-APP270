import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/widgets/app_drawer.dart';
import '../../core/widgets/game_photo.dart';
import '../../data/repositories/traditional_games_catalog.dart';
import 'models/tamil_nadu_games_content.dart';

/// Dedicated screen highlighting Tamil Nadu's traditional games, their
/// historical roots, cultural background, and lasting community importance.
class TamilNaduGamesScreen extends StatelessWidget {
  const TamilNaduGamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = context.scorelyColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final companionGame = TraditionalGamesCatalog.byId(
      TamilNaduGamesContent.companionGameId,
    );

    return Scaffold(
      drawer: const AppDrawer(currentRoute: AppRoutes.tamilNaduGames),
      appBar: AppBar(
        leading: Builder(
          builder: (drawerContext) => IconButton(
            tooltip: 'Open navigation menu',
            icon: const Icon(AppIcons.menu),
            onPressed: () => Scaffold.of(drawerContext).openDrawer(),
          ),
        ),
        title: const Text('Tamil Nadu Games'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          // Regional heritage hero banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: tokens.orangeAccent
                    .withValues(alpha: isDark ? 0.50 : 0.30),
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                        const Color(0xFF4B2812),
                        const Color(0xFF2B2017),
                        const Color(0xFF1D3627),
                      ]
                    : [
                        const Color(0xFFFFE4CA),
                        const Color(0xFFFAF3E3),
                        const Color(0xFFD8EFE0),
                      ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                  child: Text(
                    'REGIONAL SPOTLIGHT • TAMILAKAM',
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                      letterSpacing: 0.7,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  TamilNaduGamesContent.heading,
                  style: textTheme.headlineMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  TamilNaduGamesContent.tamilSubtitle,
                  style: textTheme.titleSmall?.copyWith(
                    color: tokens.greenAccent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  TamilNaduGamesContent.overview,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface.withValues(alpha: 0.90),
                    height: 1.46,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),

          // Cultural background themes
          Text('Cultural Background', style: textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            'Four traditions shaping Tamil Nadu’s living heritage of play',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          ...TamilNaduGamesContent.culturalThemes.map(
            (theme) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _CulturalThemeCard(theme: theme),
            ),
          ),
          const SizedBox(height: 16),

          // 5 Core Tamil Nadu Game Spotlights
          Text(
            '5 Iconic Tamil Nadu Games',
            style: textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          Text(
            'Historical roots, traditional settings, and lasting importance',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          ...TamilNaduGamesContent.spotlights.map(
            (spotlight) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _TamilGameSpotlightCard(spotlight: spotlight),
            ),
          ),

          // Companion South Indian classic
          if (companionGame != null) ...[
            const SizedBox(height: 6),
            Text('Companion Classic', style: textTheme.titleLarge),
            const SizedBox(height: 8),
            Card(
              color: colorScheme.secondaryContainer
                  .withValues(alpha: isDark ? 0.50 : 0.68),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () =>
                    context.push(AppRoutes.gameDetailsPath(companionGame.id)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            AppIcons.forGameCategory(companionGame.category),
                            color: colorScheme.secondary,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '${companionGame.name} (${TamilNaduGamesContent.companionTamilScript})',
                              style: textTheme.titleMedium?.copyWith(
                                color: colorScheme.onSecondaryContainer,
                              ),
                            ),
                          ),
                          Icon(
                            AppIcons.arrowForward,
                            size: 18,
                            color: colorScheme.onSecondaryContainer,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        TamilNaduGamesContent.companionNote,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                          height: 1.42,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 18),

          OutlinedButton.icon(
            onPressed: () => context.go(AppRoutes.heritage),
            icon: const Icon(AppIcons.historyEdu, size: 18),
            label: const Text('Back to All Cultural Heritage'),
          ),
        ],
      ),
    );
  }
}

class _CulturalThemeCard extends StatelessWidget {
  const _CulturalThemeCard({required this.theme});

  final TamilCulturalTheme theme;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final accent = Color(theme.accentHex);

    return Card(
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(width: 5, color: accent),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      theme.title,
                      style: textTheme.titleMedium?.copyWith(color: accent),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      theme.description,
                      style: textTheme.bodyMedium?.copyWith(height: 1.4),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TamilGameSpotlightCard extends StatelessWidget {
  const _TamilGameSpotlightCard({required this.spotlight});

  final TamilGameSpotlight spotlight;

  @override
  Widget build(BuildContext context) {
    final game = TraditionalGamesCatalog.byId(spotlight.gameId);
    if (game == null) return const SizedBox.shrink();

    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final accent = Color(game.accentHex);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 162,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                GamePhoto(game: game, fallbackIconSize: 40),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x11000000), Color(0x991D130E)],
                    ),
                  ),
                ),
                Positioned(
                  left: 14,
                  right: 14,
                  bottom: 10,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        game.name,
                        style: textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        '${spotlight.tamilScript} • ${game.categoryLabel}',
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.white.withValues(alpha: 0.92),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(height: 4, width: double.infinity, color: accent),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: colorScheme.outlineVariant),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(AppIcons.location, size: 14, color: accent),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          spotlight.setting,
                          style: textTheme.labelSmall?.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text('Cultural Background', style: textTheme.titleSmall),
                const SizedBox(height: 4),
                Text(
                  spotlight.background,
                  style: textTheme.bodyMedium?.copyWith(height: 1.42),
                ),
                const SizedBox(height: 10),
                Text('Why It Matters', style: textTheme.titleSmall),
                const SizedBox(height: 4),
                Text(
                  spotlight.importance,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface.withValues(alpha: 0.90),
                    height: 1.42,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            context.push(AppRoutes.gameDetailsPath(game.id)),
                        icon: const Icon(AppIcons.info, size: 16),
                        label: const Text('Details'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () =>
                            context.push(AppRoutes.howToPlayPath(game.id)),
                        icon: const Icon(AppIcons.howToPlay, size: 16),
                        label: const Text('Play Guide'),
                      ),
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
