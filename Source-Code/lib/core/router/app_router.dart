import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/analytics/analytics_screen.dart';
import '../../features/facts/interesting_facts_screen.dart';
import '../../features/favourites/favourites_screen.dart';
import '../../features/games/game_details_screen.dart';
import '../../features/games/games_screen.dart';
import '../../features/games/how_to_play_screen.dart';
import '../../features/heritage/cultural_heritage_screen.dart';
import '../../features/heritage/tamil_nadu_games_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/quiz/models/quiz_result.dart';
import '../../features/quiz/quiz_result_screen.dart';
import '../../features/quiz/quiz_screen.dart';
import '../../features/rules/rules_screen.dart';
import '../../features/scoring/score_calculator_screen.dart';
import '../../features/scoring/scoring_screen.dart';
import '../../features/search/search_screen.dart';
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
  static const String rules = '/rules';
  static const String scoring = '/scoring';
  static const String scoreCalculator = '/score-calculator';
  static const String heritage = '/heritage';
  static const String tamilNaduGames = '/tamil-nadu-games';
  static const String facts = '/facts';
  static const String search = '/search';
  static const String favourites = '/favourites';
  static const String quiz = '/quiz';
  static const String quizResult = '/quiz/result';
  static const String profile = '/profile';
  static const String analytics = '/analytics';
  static const String settings = '/settings';

  /// Builds the route path for a specific traditional game's details page.
  static String gameDetailsPath(String gameId) => '/games/$gameId';

  /// Builds the route path for a specific game's step-by-step guide.
  static String howToPlayPath(String gameId) => '/games/$gameId/how-to-play';

  /// Builds the route path for the Rules screen focused on [gameId].
  static String rulesForGamePath(String gameId) => '/rules?game=$gameId';

  /// Builds the route path for the Scoring screen focused on [gameId].
  static String scoringForGamePath(String gameId) => '/scoring?game=$gameId';

  /// Builds the route path for the Score Calculator focused on [gameId].
  static String scoreCalculatorForGamePath(String gameId) =>
      '/score-calculator?game=$gameId';
}

/// Builds a smooth fade + subtle upward slide transition for pushed screens.
CustomTransitionPage<void> _buildTransitionPage({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 240),
    reverseTransitionDuration: const Duration(milliseconds: 200),
    transitionsBuilder: (context, animation, secondaryAnimation, pageChild) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.03),
            end: Offset.zero,
          ).animate(curved),
          child: pageChild,
        ),
      );
    },
  );
}

/// Application [GoRouter] provider configured with splash entry and
/// stateful 5-tab bottom navigation (Home, Games, Favourite, Quiz, Profile).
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
        pageBuilder: (context, state) {
          final gameId = state.pathParameters['gameId'] ?? '';
          return _buildTransitionPage(
            state: state,
            child: GameDetailsScreen(gameId: gameId),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.howToPlay,
        pageBuilder: (context, state) {
          final gameId = state.pathParameters['gameId'] ?? '';
          return _buildTransitionPage(
            state: state,
            child: HowToPlayScreen(gameId: gameId),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.rules,
        pageBuilder: (context, state) {
          final gameId = state.uri.queryParameters['game'];
          return _buildTransitionPage(
            state: state,
            child: RulesScreen(initialGameId: gameId),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.scoring,
        pageBuilder: (context, state) {
          final gameId = state.uri.queryParameters['game'];
          return _buildTransitionPage(
            state: state,
            child: ScoringScreen(initialGameId: gameId),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.scoreCalculator,
        pageBuilder: (context, state) {
          final gameId = state.uri.queryParameters['game'];
          return _buildTransitionPage(
            state: state,
            child: ScoreCalculatorScreen(initialGameId: gameId),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.heritage,
        pageBuilder: (context, state) => _buildTransitionPage(
          state: state,
          child: const CulturalHeritageScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.tamilNaduGames,
        pageBuilder: (context, state) => _buildTransitionPage(
          state: state,
          child: const TamilNaduGamesScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.facts,
        pageBuilder: (context, state) => _buildTransitionPage(
          state: state,
          child: const InterestingFactsScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.search,
        pageBuilder: (context, state) {
          final query = state.uri.queryParameters['q'] ?? '';
          return _buildTransitionPage(
            state: state,
            child: SearchScreen(initialQuery: query),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.quizResult,
        pageBuilder: (context, state) {
          final result =
              state.extra is QuizResult ? state.extra as QuizResult : null;
          return _buildTransitionPage(
            state: state,
            child: QuizResultScreen(result: result),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.analytics,
        pageBuilder: (context, state) => _buildTransitionPage(
          state: state,
          child: const AnalyticsScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.settings,
        pageBuilder: (context, state) => _buildTransitionPage(
          state: state,
          child: const SettingsScreen(),
        ),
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
                path: AppRoutes.favourites,
                builder: (context, state) => const FavouritesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.quiz,
                builder: (context, state) => const QuizScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
