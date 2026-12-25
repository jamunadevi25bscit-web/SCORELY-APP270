import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/widgets/app_drawer.dart';
import '../../core/widgets/scorely_logo.dart';
import '../../data/models/traditional_game_model.dart';
import '../../data/repositories/traditional_games_catalog.dart';
import 'models/heritage_content.dart';
import 'widgets/tamil_nadu_section.dart';

/// Showcases the deep history, regional traditions, and cultural importance
/// of India's traditional games.
class CulturalHeritageScreen extends StatelessWidget {
  const CulturalHeritageScreen({super.key});

  IconData _iconForPillar(String key) {
    return switch (key) {
      'players' => AppIcons.players,
      'strategy' => AppIcons.strategyGame,
      'outdoor' => AppIcons.outdoorGame,
      'values' => AppIcons.historyEdu,
      'craft' => AppIcons.craft,
      'region' => AppIcons.location,
      _ => AppIcons.heritage,
    };
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = context.scorelyColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final games = TraditionalGamesCatalog.all;

    return Scaffold(
      drawer: const AppDrawer(currentRoute: AppRoutes.heritage),
      appBar: AppBar(
        leading: Builder(
          builder: (drawerContext) => IconButton(
            tooltip: 'Open navigation menu',
            icon: const Icon(AppIcons.menu),
            onPressed: () => Scaffold.of(drawerContext).openDrawer(),
          ),
        ),
        title: const Text('Cultural Heritage'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          // Heritage hero card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: tokens.orangeAccent
                    .withValues(alpha: isDark ? 0.45 : 0.28),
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
                    const ScorelyLogo(size: 56),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Living Heritage',
                            style: textTheme.headlineSmall?.copyWith(
                              color: colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            AppConstants.appTagline,
                            style: textTheme.bodySmall?.copyWith(
                              color: tokens.greenAccent,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  'Traditional Indian games are far more than pastimes. Carved on temple stones, sung in folk poetry, and passed from elders to children, they carry millennia of wisdom, community warmth, mathematical thinking, and joyful resilience.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface.withValues(alpha: 0.90),
                    height: 1.48,
                  ),
                ),
                const SizedBox(height: 14),
                const Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _HeroStatChip(label: '4,000+ Years of Play'),
                    _HeroStatChip(label: '10 Iconic Traditions'),
                    _HeroStatChip(label: 'Zero-Screen Bonding'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Highlighted Tamil Nadu Traditional Games section
          const TamilNaduGamesSection(),
          const SizedBox(height: 24),

          // Section 1: Historical Timeline
          _SectionHeading(
            icon: AppIcons.timeline,
            iconColor: tokens.orangeAccent,
            title: 'Journey Through History',
            subtitle: 'How traditional Indian games evolved across eras',
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < CulturalHeritageContent.timeline.length; i++)
            _TimelineEraCard(
              era: CulturalHeritageContent.timeline[i],
              isLast: i == CulturalHeritageContent.timeline.length - 1,
            ),
          const SizedBox(height: 20),

          // Section 2: Pillars of Cultural Importance
          _SectionHeading(
            icon: AppIcons.heritage,
            iconColor: tokens.greenAccent,
            title: 'Why These Games Matter',
            subtitle: 'Core cultural, social, and educational values',
          ),
          const SizedBox(height: 12),
          ...CulturalHeritageContent.pillars.map(
            (pillar) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _PillarCard(
                pillar: pillar,
                icon: _iconForPillar(pillar.iconKey),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Section 3: Festivals & Regional Traditions
          _SectionHeading(
            icon: AppIcons.festival,
            iconColor: colorScheme.tertiary,
            title: 'Festivals & Traditions',
            subtitle: 'Where play meets celebration across India',
          ),
          const SizedBox(height: 12),
          ...CulturalHeritageContent.festivals.map(
            (tradition) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _FestivalCard(tradition: tradition),
            ),
          ),
          const SizedBox(height: 16),

          // Section 4: Heritage Spotlight for All 10 Games
          _SectionHeading(
            icon: AppIcons.historyEdu,
            iconColor: colorScheme.primary,
            title: 'Heritage Stories (10 Games)',
            subtitle: 'Tap any game to read its full history and rules',
          ),
          const SizedBox(height: 12),
          ...games.map(
            (game) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _GameHeritageSpotlight(
                game: game,
                onTap: () => context.push(AppRoutes.gameDetailsPath(game.id)),
              ),
            ),
          ),
          const SizedBox(height: 10),

          // Footer CTAs
          FilledButton.icon(
            onPressed: () => context.go(AppRoutes.games),
            icon: const Icon(AppIcons.explore, size: 20),
            label: const Text('Explore All 10 Traditional Games'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () => context.push(AppRoutes.facts),
            icon: const Icon(AppIcons.lightbulb, size: 19),
            label: const Text('Read Interesting Facts'),
          ),
        ],
      ),
    );
  }
}

class _HeroStatChip extends StatelessWidget {
  const _HeroStatChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Text(
        label,
        style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurface),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor, size: 22),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: textTheme.titleLarge),
              Text(subtitle, style: textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}

class _TimelineEraCard extends StatelessWidget {
  const _TimelineEraCard({required this.era, required this.isLast});

  final HeritageEra era;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final accent = Color(era.accentHex);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 24,
            child: Column(
              children: [
                Container(
                  width: 14,
                  height: 14,
                  margin: const EdgeInsets.only(top: 16),
                  decoration: BoxDecoration(
                    color: accent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: colorScheme.surface,
                      width: 2,
                    ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: colorScheme.outlineVariant,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                          era.period,
                          style: textTheme.labelSmall?.copyWith(color: accent),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(era.title, style: textTheme.titleMedium),
                      const SizedBox(height: 4),
                      Text(
                        era.description,
                        style: textTheme.bodyMedium?.copyWith(height: 1.42),
                      ),
                      if (era.relatedGameIds.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: era.relatedGameIds.map((id) {
                            final game = TraditionalGamesCatalog.byId(id);
                            if (game == null) return const SizedBox.shrink();
                            return ActionChip(
                              label: Text(game.name),
                              visualDensity: VisualDensity.compact,
                              onPressed: () => context.push(
                                AppRoutes.gameDetailsPath(game.id),
                              ),
                            );
                          }).toList(growable: false),
                        ),
                      ],
                    ],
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

class _PillarCard extends StatelessWidget {
  const _PillarCard({required this.pillar, required this.icon});

  final CulturalPillar pillar;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final accent = Color(pillar.accentHex);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: accent, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(pillar.title, style: textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    pillar.summary,
                    style: textTheme.bodyMedium?.copyWith(height: 1.4),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FestivalCard extends StatelessWidget {
  const _FestivalCard({required this.tradition});

  final FestivalTradition tradition;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      color: colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(tradition.festival, style: textTheme.titleMedium),
                ),
                Text(
                  tradition.region,
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              tradition.story,
              style: textTheme.bodyMedium?.copyWith(height: 1.4),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: tradition.games
                  .map(
                    (name) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.secondaryContainer
                            .withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        name,
                        style: textTheme.labelSmall?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  )
                  .toList(growable: false),
            ),
          ],
        ),
      ),
    );
  }
}

class _GameHeritageSpotlight extends StatelessWidget {
  const _GameHeritageSpotlight({required this.game, required this.onTap});

  final TraditionalGame game;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final accent = Color(game.accentHex);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(game.name, style: textTheme.titleMedium),
                        ),
                        Icon(
                          AppIcons.arrowForward,
                          size: 16,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ],
                    ),
                    Text(
                      game.origin,
                      style: textTheme.labelSmall?.copyWith(color: accent),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      game.culturalNote,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
