import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_icons.dart';

/// Adaptive bottom-navigation shell hosting SCORELY's five main tabs:
/// Home, Games, Favourite, Quiz, and Profile.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onDestinationSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _onDestinationSelected,
        destinations: const [
          NavigationDestination(
            icon: Icon(AppIcons.homeOutlined),
            selectedIcon: Icon(AppIcons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(AppIcons.exploreOutlined),
            selectedIcon: Icon(AppIcons.explore),
            label: 'Games',
          ),
          NavigationDestination(
            icon: Icon(AppIcons.favouriteOutlined),
            selectedIcon: Icon(AppIcons.favourite),
            label: 'Favourite',
          ),
          NavigationDestination(
            icon: Icon(AppIcons.quizOutlined),
            selectedIcon: Icon(AppIcons.quiz),
            label: 'Quiz',
          ),
          NavigationDestination(
            icon: Icon(AppIcons.profileOutlined),
            selectedIcon: Icon(AppIcons.profile),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
