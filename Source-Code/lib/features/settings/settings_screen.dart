import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/widgets/app_drawer.dart';
import '../../core/widgets/scorely_logo.dart';
import '../../providers/app_providers.dart';

/// Application preferences screen (theme mode, brand palette, quick links,
/// local data management, and app info).
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _confirmAndReset({
    required BuildContext context,
    required String title,
    required String message,
    required Future<void> Function() onConfirm,
    required String doneMessage,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await onConfirm();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(doneMessage)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final tokens = context.scorelyColors;

    return Scaffold(
      drawer: const AppDrawer(currentRoute: AppRoutes.settings),
      appBar: AppBar(
        leading: Navigator.of(context).canPop()
            ? IconButton(
                tooltip: 'Back',
                icon: const Icon(AppIcons.arrowBack),
                onPressed: () => Navigator.of(context).pop(),
              )
            : Builder(
                builder: (drawerContext) => IconButton(
                  tooltip: 'Open navigation menu',
                  icon: const Icon(AppIcons.menu),
                  onPressed: () => Scaffold.of(drawerContext).openDrawer(),
                ),
              ),
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Appearance', style: textTheme.titleMedium),
                  const SizedBox(height: 12),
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
                    onSelectionChanged: (selection) {
                      ref
                          .read(themeModeProvider.notifier)
                          .setThemeMode(selection.first);
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(AppIcons.palette, color: colorScheme.primary),
                      const SizedBox(width: 8),
                      Text('Theme Palette', style: textTheme.titleMedium),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _ColorSwatchChip(
                          label: 'Orange',
                          color: tokens.orangeAccent,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _ColorSwatchChip(
                          label: 'Green',
                          color: tokens.greenAccent,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _ColorSwatchChip(
                          label: 'Cream',
                          color: tokens.creamSurface,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _ColorSwatchChip(
                          label: 'Brown',
                          color: tokens.brownInk,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                ListTile(
                  leading: Icon(AppIcons.analytics, color: colorScheme.primary),
                  title: const Text('Insights & Analytics'),
                  subtitle: const Text('Game charts & quiz progress'),
                  trailing: const Icon(AppIcons.arrowForward, size: 18),
                  onTap: () => context.push(AppRoutes.analytics),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(AppIcons.profile, color: colorScheme.secondary),
                  title: const Text('Profile'),
                  subtitle: const Text('Edit user info & view favourites'),
                  trailing: const Icon(AppIcons.arrowForward, size: 18),
                  onTap: () => context.go(AppRoutes.profile),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                ListTile(
                  leading: Icon(AppIcons.search, color: colorScheme.tertiary),
                  title: const Text('Clear Recent Searches'),
                  onTap: () => _confirmAndReset(
                    context: context,
                    title: 'Clear Recent Searches?',
                    message: 'Removes saved search queries from this device.',
                    onConfirm: () =>
                        ref.read(recentSearchesProvider.notifier).clear(),
                    doneMessage: 'Recent searches cleared',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(AppIcons.delete, color: colorScheme.error),
                  title: const Text('Reset Quiz History'),
                  onTap: () => _confirmAndReset(
                    context: context,
                    title: 'Reset Quiz History?',
                    message:
                        'Resets your best quiz score and attempt history to zero.',
                    onConfirm: () async {
                      await ref.read(bestQuizScoreProvider.notifier).reset();
                      await ref.read(quizHistoryProvider.notifier).clear();
                    },
                    doneMessage: 'Quiz history reset',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Card(
            child: ListTile(
              leading: ScorelyLogo(size: 48, useCardBackground: true),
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

class _ColorSwatchChip extends StatelessWidget {
  const _ColorSwatchChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Container(
          height: 36,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: colorScheme.outlineVariant),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: textTheme.labelSmall),
      ],
    );
  }
}
