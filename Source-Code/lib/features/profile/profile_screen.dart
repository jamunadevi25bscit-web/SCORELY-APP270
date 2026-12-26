import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/widgets/app_drawer.dart';
import '../../core/widgets/favourite_button.dart';
import '../../core/widgets/scorely_logo.dart';
import '../../core/widgets/scorely_motion.dart';
import '../../data/models/traditional_game_model.dart';
import '../../data/repositories/traditional_games_catalog.dart';
import '../../providers/app_providers.dart';
import '../quiz/models/quiz_questions.dart';
import 'models/user_profile.dart';

/// User profile screen showcasing user information, saved favourite games,
/// quiz performance analytics & history, theme settings, and quick links.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  Future<void> _editProfile(
    BuildContext context,
    WidgetRef ref,
    UserProfile profile,
  ) async {
    final updated = await showDialog<UserProfile>(
      context: context,
      builder: (dialogContext) => _EditProfileDialog(profile: profile),
    );

    if (updated != null) {
      await ref.read(userProfileProvider.notifier).updateProfile(
            name: updated.name,
            region: updated.region,
            bio: updated.bio,
          );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider);
    final favouriteIds = ref.watch(favouriteGamesProvider);
    final bestQuizScore = ref.watch(bestQuizScoreProvider);
    final quizHistory = ref.watch(quizHistoryProvider);
    final themeMode = ref.watch(themeModeProvider);

    final favouriteGames = TraditionalGamesCatalog.all
        .where((g) => favouriteIds.contains(g.id))
        .toList(growable: false);
    final totalQuestions = TraditionalGamesQuizBank.all.length;
    final totalGames = TraditionalGamesCatalog.all.length;

    final averagePct = quizHistory.isNotEmpty
        ? quizHistory.map((e) => e.percentage).reduce((a, b) => a + b) /
            quizHistory.length
        : 0.0;
    final totalCorrect = quizHistory.fold<int>(
      0,
      (sum, attempt) => sum + attempt.correctCount,
    );

    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = context.scorelyColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
            tooltip: 'Edit profile',
            icon: const Icon(AppIcons.edit),
            onPressed: () => _editProfile(context, ref, profile),
          ),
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
          // 1. User Information Banner
          StaggeredEntrance(
            child: Container(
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
                          const ScorelyLogo(size: 64),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  profile.name,
                                  style: textTheme.headlineSmall,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 3),
                                Row(
                                  children: [
                                    Icon(
                                      AppIcons.location,
                                      size: 14,
                                      color: tokens.greenAccent,
                                    ),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        profile.region,
                                        style: textTheme.bodySmall?.copyWith(
                                          color: tokens.greenAccent,
                                          fontWeight: FontWeight.w700,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  AppConstants.appTagline,
                                  style: textTheme.labelSmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        profile.bio,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurface.withValues(alpha: 0.88),
                        ),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: () => _editProfile(context, ref, profile),
                        icon: const Icon(AppIcons.edit, size: 16),
                        label: const Text('Edit Profile Info'),
                        style: OutlinedButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Quick overview stats
          Row(
            children: [
              Expanded(
                child: _ProfileStatCard(
                  icon: AppIcons.favourite,
                  value: '${favouriteGames.length}',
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
          const SizedBox(height: 22),

          // 2. Quiz Performance Section
          Row(
            children: [
              Text('Quiz Performance', style: textTheme.titleLarge),
              const Spacer(),
              TextButton.icon(
                onPressed: () => context.go(AppRoutes.quiz),
                icon: const Icon(AppIcons.play, size: 16),
                label: const Text('Take Quiz'),
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: quizHistory.isEmpty && bestQuizScore == 0
                  ? Column(
                      children: [
                        Icon(
                          AppIcons.quizOutlined,
                          size: 40,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'No quiz attempts yet',
                          style: textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Take the 12-question Traditional Games Quiz to track your accuracy and rank.',
                          style: textTheme.bodySmall,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: () => context.go(AppRoutes.quiz),
                          icon: const Icon(AppIcons.quiz, size: 18),
                          label: const Text('Start Heritage Quiz'),
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _MiniPerfMetric(
                                label: 'Attempts',
                                value: '${quizHistory.length}',
                              ),
                            ),
                            Expanded(
                              child: _MiniPerfMetric(
                                label: 'Avg Accuracy',
                                value: '${averagePct.round()}%',
                              ),
                            ),
                            Expanded(
                              child: _MiniPerfMetric(
                                label: 'Total Correct',
                                value: '$totalCorrect',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: ((bestQuizScore / totalQuestions)
                                .clamp(0.0, 1.0)),
                            minHeight: 7,
                            color: colorScheme.secondary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Best progress: $bestQuizScore / $totalQuestions correct',
                          style: textTheme.bodySmall,
                        ),
                        if (quizHistory.isNotEmpty) ...[
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 12),
                            child: Divider(height: 1),
                          ),
                          Text('Recent Attempts', style: textTheme.titleSmall),
                          const SizedBox(height: 8),
                          ...quizHistory.take(4).map(
                                (attempt) => Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: _AttemptRow(attempt: attempt),
                                ),
                              ),
                        ],
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 22),

          // 3. Favourite Games Section
          Row(
            children: [
              Text('Favourite Games', style: textTheme.titleLarge),
              const Spacer(),
              TextButton.icon(
                onPressed: () => context.go(AppRoutes.favourites),
                icon: const Icon(AppIcons.arrowForward, size: 16),
                iconAlignment: IconAlignment.end,
                label: const Text('See All'),
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (favouriteGames.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      AppIcons.favouriteOutlined,
                      size: 38,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'No favourite games saved yet',
                      style: textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tap the heart icon on any traditional game card to pin it here.',
                      style: textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () => context.go(AppRoutes.games),
                      icon: const Icon(AppIcons.explore, size: 18),
                      label: const Text('Browse Games'),
                    ),
                  ],
                ),
              ),
            )
          else
            ...favouriteGames.take(5).map(
                  (game) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _FavouritePreviewTile(game: game),
                  ),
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
                const Divider(height: 1),
                _ProfileLinkTile(
                  icon: AppIcons.analytics,
                  title: 'Insights & Analytics',
                  subtitle: 'Charts for games and quiz accuracy',
                  onTap: () => context.push(AppRoutes.analytics),
                ),
              ],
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

class _MiniPerfMetric extends StatelessWidget {
  const _MiniPerfMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Text(
          value,
          style: textTheme.titleLarge?.copyWith(color: colorScheme.primary),
        ),
        const SizedBox(height: 2),
        Text(label, style: textTheme.labelSmall),
      ],
    );
  }
}

class _AttemptRow extends StatelessWidget {
  const _AttemptRow({required this.attempt});

  final QuizAttemptRecord attempt;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final dateStr = DateFormat('MMM d, y').format(attempt.playedAt);

    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colorScheme.secondaryContainer,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            attempt.grade,
            style: textTheme.labelMedium?.copyWith(
              color: colorScheme.onSecondaryContainer,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                attempt.verdict,
                style: textTheme.titleSmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                '$dateStr • ${attempt.percentage.round()}%',
                style: textTheme.bodySmall,
              ),
            ],
          ),
        ),
        Text(
          '${attempt.marksObtained}/${attempt.totalMarks}',
          style: textTheme.titleSmall?.copyWith(color: colorScheme.primary),
        ),
      ],
    );
  }
}

class _FavouritePreviewTile extends StatelessWidget {
  const _FavouritePreviewTile({required this.game});

  final TraditionalGame game;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final accent = Color(game.accentHex);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            AppIcons.forGameCategory(game.category),
            color: accent,
          ),
        ),
        title: Text(game.name, style: textTheme.titleMedium),
        subtitle: Text(
          '${game.origin} • ${game.environmentLabel} • ${game.playersLabel}',
          style: textTheme.bodySmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: FavouriteButton(
          gameId: game.id,
          gameName: game.name,
          size: 20,
          compact: true,
        ),
        onTap: () => context.push(AppRoutes.gameDetailsPath(game.id)),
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

class _EditProfileDialog extends StatefulWidget {
  const _EditProfileDialog({required this.profile});

  final UserProfile profile;

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _regionController;
  late final TextEditingController _bioController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.profile.name);
    _regionController = TextEditingController(text: widget.profile.region);
    _bioController = TextEditingController(text: widget.profile.bio);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _regionController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Profile'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Display Name',
                prefixIcon: Icon(AppIcons.profileOutlined),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _regionController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'City / Region',
                prefixIcon: Icon(AppIcons.location),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _bioController,
              maxLines: 2,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'About You',
                prefixIcon: Icon(AppIcons.notes),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(
            widget.profile.copyWith(
              name: _nameController.text,
              region: _regionController.text,
              bio: _bioController.text,
            ),
          ),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
