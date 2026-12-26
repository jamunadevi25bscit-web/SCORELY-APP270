import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/app_constants.dart';
import '../router/app_router.dart';
import '../theme/app_icons.dart';
import 'scorely_logo.dart';

/// Slide-out heritage navigation menu drawer for SCORELY.
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, required this.currentRoute});

  final String currentRoute;

  void _navigate(BuildContext context, String route) {
    Navigator.of(context).pop();
    if (currentRoute != route) {
      context.go(route);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Drawer(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.paddingOf(context).top + 24,
              20,
              22,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  colorScheme.primaryContainer,
                  colorScheme.secondaryContainer,
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ScorelyLogo(size: 56),
                const SizedBox(height: 14),
                Text(
                  AppConstants.appName,
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2.0,
                    color: colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  AppConstants.appTagline,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              children: [
                _DrawerNavTile(
                  icon: AppIcons.home,
                  label: 'Home',
                  selected: currentRoute == AppRoutes.dashboard,
                  onTap: () => _navigate(context, AppRoutes.dashboard),
                ),
                _DrawerNavTile(
                  icon: AppIcons.search,
                  label: 'Search Games',
                  selected: currentRoute == AppRoutes.search,
                  onTap: () => _navigate(context, AppRoutes.search),
                ),
                _DrawerNavTile(
                  icon: AppIcons.explore,
                  label: 'Traditional Games',
                  selected: currentRoute == AppRoutes.games,
                  onTap: () => _navigate(context, AppRoutes.games),
                ),
                _DrawerNavTile(
                  icon: AppIcons.favourite,
                  label: 'Favourite Games',
                  selected: currentRoute == AppRoutes.favourites,
                  onTap: () => _navigate(context, AppRoutes.favourites),
                ),
                _DrawerNavTile(
                  icon: AppIcons.rules,
                  label: 'Rules & Regulations',
                  selected: currentRoute == AppRoutes.rules,
                  onTap: () => _navigate(context, AppRoutes.rules),
                ),
                _DrawerNavTile(
                  icon: AppIcons.scoring,
                  label: 'Scoring Guide',
                  selected: currentRoute == AppRoutes.scoring,
                  onTap: () => _navigate(context, AppRoutes.scoring),
                ),
                _DrawerNavTile(
                  icon: AppIcons.calculate,
                  label: 'Score Calculator',
                  selected: currentRoute == AppRoutes.scoreCalculator,
                  onTap: () => _navigate(context, AppRoutes.scoreCalculator),
                ),
                _DrawerNavTile(
                  icon: AppIcons.heritage,
                  label: 'Cultural Heritage',
                  selected: currentRoute == AppRoutes.heritage,
                  onTap: () => _navigate(context, AppRoutes.heritage),
                ),
                _DrawerNavTile(
                  icon: AppIcons.location,
                  label: 'Tamil Nadu Games',
                  selected: currentRoute == AppRoutes.tamilNaduGames,
                  onTap: () => _navigate(context, AppRoutes.tamilNaduGames),
                ),
                _DrawerNavTile(
                  icon: AppIcons.lightbulb,
                  label: 'Interesting Facts',
                  selected: currentRoute == AppRoutes.facts,
                  onTap: () => _navigate(context, AppRoutes.facts),
                ),
                _DrawerNavTile(
                  icon: AppIcons.quiz,
                  label: 'Games Quiz',
                  selected: currentRoute == AppRoutes.quiz,
                  onTap: () => _navigate(context, AppRoutes.quiz),
                ),
                _DrawerNavTile(
                  icon: AppIcons.profile,
                  label: 'Profile',
                  selected: currentRoute == AppRoutes.profile,
                  onTap: () => _navigate(context, AppRoutes.profile),
                ),
                _DrawerNavTile(
                  icon: AppIcons.analytics,
                  label: 'Analytics',
                  selected: currentRoute == AppRoutes.analytics,
                  onTap: () => _navigate(context, AppRoutes.analytics),
                ),
                _DrawerNavTile(
                  icon: AppIcons.settings,
                  label: 'Settings',
                  selected: currentRoute == AppRoutes.settings,
                  onTap: () => _navigate(context, AppRoutes.settings),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Divider(),
                ),
                ListTile(
                  leading: const Icon(AppIcons.info),
                  title: const Text('About ${AppConstants.appName}'),
                  subtitle: const Text(AppConstants.appSubtitle),
                  onTap: () {
                    Navigator.of(context).pop();
                    showAboutDialog(
                      context: context,
                      applicationName: AppConstants.appName,
                      applicationVersion: AppConstants.appVersion,
                      applicationIcon: const ScorelyLogo(
                        size: 48,
                        useCardBackground: true,
                      ),
                      children: const [
                        Text(
                          '${AppConstants.appTagline}\n\nCelebrate and preserve timeless traditional Indian games with scores, rules, and cultural stories.',
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Version ${AppConstants.appVersion}',
              style: textTheme.labelSmall,
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerNavTile extends StatelessWidget {
  const _DrawerNavTile({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: ListTile(
        selected: selected,
        selectedTileColor: colorScheme.primaryContainer.withValues(alpha: 0.75),
        selectedColor: colorScheme.onPrimaryContainer,
        leading: Icon(
          icon,
          color: selected ? colorScheme.primary : colorScheme.onSurfaceVariant,
        ),
        title: Text(label),
        onTap: onTap,
      ),
    );
  }
}
