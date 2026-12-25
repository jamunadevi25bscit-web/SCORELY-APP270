import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/analytics/analytics_screen.dart';
import '../../features/games/game_details_screen.dart';
import '../../features/games/games_screen.dart';
import '../../features/games/how_to_play_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../widgets/app_shell.dart';

/// Route path constants for SCORELY.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String dashboard = '/dashboard';
  static const String games = '/games';
  static const String gameDetails = '/games/:gameId';
  static const String howToPlay = '/games/:gameId/how-to-play';
  static const String analytics = '/analytics';
  static const String settings = '/settings';

  /// Builds the route path for a specific traditional game's details page.
  static String gameDetailsPath(String gameId) => '/games/$gameId';

  /// Builds the route path for a specific game's step-by-step guide.
  static String howToPlayPath(String gameId) => '/games/$gameId/how-to-play';
}

/// Application [GoRouter] provider configured with splash entry and
/// stateful bottom-tab navigation.
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.gameDetails,
        builder: (context, state) {
          final gameId = state.pathParameters['gameId'] ?? '';
          return GameDetailsScreen(gameId: gameId);
        },
      ),
      GoRoute(
        path: AppRoutes.howToPlay,
        builder: (context, state) {
          final gameId = state.pathParameters['gameId'] ?? '';
          return HowToPlayScreen(gameId: gameId);
        },
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.dashboard,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.games,
                builder: (context, state) => const GamesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.analytics,
                builder: (context, state) => const AnalyticsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.settings,
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
