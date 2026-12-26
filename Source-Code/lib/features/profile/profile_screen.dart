import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/widgets/app_drawer.dart';
import '../../core/widgets/scorely_logo.dart';
import '../../data/repositories/traditional_games_catalog.dart';
import '../../providers/app_providers.dart';
import '../quiz/models/quiz_questions.dart';

/// User profile hub summarizing saved favourites, quiz high score,
/// quick access to heritage guides, and appearance preferences.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  Future<void> _editName(
    BuildContext context,
    WidgetRef ref,
    String currentName,
  ) async {
    final controller = TextEditingController(text: currentName);
    final updated = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit Profile Name'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: 'Display Name'),
          onSubmitted: (value) => Navigator.of(dialogContext).pop(value.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(dialogContext).pop(controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (updated != null && updated.isNotEmpty) {
      await ref.read(userNameProvider.notifier).setName(updated);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userName = ref.watch(userNameProvider);
    final favouriteCount = ref.watch(favouriteGamesProvider).length;
    final bestQuizScore = ref.watch(bestQuizScoreProvider);
    final themeMode = ref.watch(themeModeProvider);

    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = context.scorelyColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final totalQuestions = TraditionalGamesQuizBank.all.length;
    final totalGames = TraditionalGamesCatalog.all.length;

    return Scaffold(
      drawer: const AppDrawer(currentRoute: AppRoutes.profile),
      appBar: AppBar(
        leading: Builder(
          builder: (drawerContext) => IconButton(
            tooltip: 'Open navigation menu',
            icon: const Icon(AppIcons.menu),
            onPressed: () => Scaffold.of(drawerContext).openDrawer(),
          ),
        ),
        title: const Text('Profile'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(AppIcons.settingsOutlined),
            onPressed: () => context.push(AppRoutes.settings),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          // Profile header banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color:
                    tokens.orangeAccent.withValues(alpha: isDark ? 0.50 : 0.30),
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
            child: Row(
              children: [
                const ScorelyLogo(size: 64),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName,
                        style: textTheme.headlineSmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Traditional Games Enthusiast',
                        style: textTheme.bodySmall?.copyWith(
                          color: tokens.greenAccent,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        AppConstants.appTagline,
                        style: textTheme.labelSmall,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Edit profile name',
                  icon: Icon(AppIcons.edit, color: colorScheme.primary),
                  onPressed: () => _editName(context, ref, userName),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Live stats row
          Row(
            children: [
              Expanded(
                child: _ProfileStatCard(
                  icon: AppIcons.favourite,
                  value: '$favouriteCount',
                  label: 'Favourites',
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ProfileStatCard(
                  icon: AppIcons.trophy,
                  value: bestQuizScore > 0
                      ? '$bestQuizScore/$totalQuestions'
                      : '--',
                  label: 'Best Quiz',
                  color: colorScheme.secondary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ProfileStatCard(
                  icon: AppIcons.boardGame,
                  value: '$totalGames',
                  label: 'Games',
                  color: colorScheme.tertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Appearance quick switcher
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Appearance', style: textTheme.titleMedium),
                  const SizedBox(height: 10),
                  SegmentedButton<ThemeMode>(
                    segments: const [
                      ButtonSegment(
                        value: ThemeMode.system,
                        label: Text('System'),
                        icon: Icon(AppIcons.themeSystem),
                      ),
                      ButtonSegment(
                        value: ThemeMode.light,
                        label: Text('Light'),
                        icon: Icon(AppIcons.themeLight),
                      ),
                      ButtonSegment(
                        value: ThemeMode.dark,
                        label: Text('Dark'),
                        icon: Icon(AppIcons.themeDark),
                      ),
                    ],
                    selected: {themeMode},
                    onSelectionChanged: (selection) => ref
                        .read(themeModeProvider.notifier)
                        .setThemeMode(selection.first),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Quick links to all SCORELY sections
          Text('Explore More', style: textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                _ProfileLinkTile(
                  icon: AppIcons.rules,
                  title: 'Rules & Regulations',
                  subtitle: 'Official rules for all 10 games',
                  onTap: () => context.push(AppRoutes.rules),
                ),
                const Divider(height: 1),
                _ProfileLinkTile(
                  icon: AppIcons.scoring,
                  title: 'Scoring Guide',
                  subtitle: 'Methods, points, and winning conditions',
                  onTap: () => context.push(AppRoutes.scoring),
                ),
                const Divider(height: 1),
                _ProfileLinkTile(
                  icon: AppIcons.calculate,
                  title: 'Score Calculator',
                  subtitle: 'Live scoreboard for traditional matches',
                  onTap: () => context.push(AppRoutes.scoreCalculator),
                ),
                const Divider(height: 1),
                _ProfileLinkTile(
                  icon: AppIcons.heritage,
                  title: 'Cultural Heritage',
                  subtitle: 'History, festivals, and living traditions',
                  onTap: () => context.push(AppRoutes.heritage),
                ),
                const Divider(height: 1),
                _ProfileLinkTile(
                  icon: AppIcons.location,
                  title: 'Tamil Nadu Games',
                  subtitle: 'Regional spotlight on Tamilakam classics',
                  onTap: () => context.push(AppRoutes.tamilNaduGames),
                ),
                const Divider(height: 1),
                _ProfileLinkTile(
                  icon: AppIcons.lightbulb,
                  title: 'Interesting Facts',
                  subtitle: 'Trivia and historical milestones',
                  onTap: () => context.push(AppRoutes.facts),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Card(
            child: ListTile(
              leading: ScorelyLogo(size: 44, useCardBackground: true),
              title: Text(AppConstants.appName),
              subtitle: Text(
                '${AppConstants.appTagline}\nVersion ${AppConstants.appVersion}',
              ),
              isThreeLine: true,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileStatCard extends StatelessWidget {
  const _ProfileStatCard({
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

class _ProfileLinkTile extends StatelessWidget {
  const _ProfileLinkTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      leading: Icon(icon, color: colorScheme.primary),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Icon(
        AppIcons.arrowForward,
        size: 18,
        color: colorScheme.onSurfaceVariant,
      ),
      onTap: onTap,
    );
  }
}
