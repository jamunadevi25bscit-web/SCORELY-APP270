import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:scorely/app.dart';
import 'package:scorely/core/constants/app_constants.dart';
import 'package:scorely/core/theme/app_colors.dart';
import 'package:scorely/core/theme/app_theme.dart';
import 'package:scorely/core/utils/grade_calculator.dart';
import 'package:scorely/core/widgets/scorely_logo.dart';
import 'package:scorely/data/repositories/traditional_games_catalog.dart';
import 'package:scorely/features/analytics/analytics_screen.dart';
import 'package:scorely/features/facts/interesting_facts_screen.dart';
import 'package:scorely/features/favourites/favourites_screen.dart';
import 'package:scorely/features/games/game_details_screen.dart';
import 'package:scorely/features/games/games_screen.dart';
import 'package:scorely/features/games/how_to_play_screen.dart';
import 'package:scorely/features/games/widgets/game_card.dart';
import 'package:scorely/features/heritage/cultural_heritage_screen.dart';
import 'package:scorely/features/heritage/tamil_nadu_games_screen.dart';
import 'package:scorely/features/profile/models/user_profile.dart';
import 'package:scorely/features/profile/profile_screen.dart';
import 'package:scorely/features/quiz/models/quiz_questions.dart';
import 'package:scorely/features/quiz/models/quiz_result.dart';
import 'package:scorely/features/quiz/quiz_screen.dart';
import 'package:scorely/features/rules/rules_screen.dart';
import 'package:scorely/features/scoring/score_calculator_screen.dart';
import 'package:scorely/features/scoring/scoring_screen.dart';
import 'package:scorely/features/search/search_screen.dart';
import 'package:scorely/providers/app_providers.dart';

void main() {
  testWidgets(
    'SCORELY shows splash screen, Home screen features, search, and navigation',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
          ],
          child: const ScorelyApp(),
        ),
      );

      // Verify splash screen content
      await tester.pump(const Duration(milliseconds: 1700));
      expect(find.byType(Image), findsOneWidget);
      expect(find.text(AppConstants.appName), findsOneWidget);
      expect(find.text('Discover. Play. Preserve.'), findsOneWidget);

      // Let splash timer complete and transition to Home screen
      await tester.pump(const Duration(milliseconds: 1200));
      await tester.pumpAndSettle();

      final navBar = find.byType(NavigationBar);

      expect(find.text('Welcome to SCORELY'), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);
      expect(find.text('Explore Games'), findsOneWidget);

      // Scroll down to verify Featured Games carousel builds cleanly
      final homeScrollable = find
          .descendant(
            of: find.byType(ListView).first,
            matching: find.byType(Scrollable),
          )
          .first;
      await tester.scrollUntilVisible(
        find.text('Featured Games'),
        200,
        scrollable: homeScrollable,
      );
      expect(find.text('Featured Games'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Pallanguzhi').first,
        200,
        scrollable: homeScrollable,
      );
      expect(find.text('Pallanguzhi'), findsAtLeastNWidgets(1));

      // Scroll back to top for search and Explore CTA checks
      await tester.drag(find.byType(ListView).first, const Offset(0, 600));
      await tester.pumpAndSettle();

      // Test live search filtering on Home screen
      await tester.enterText(find.byType(TextField), 'Lagori');
      await tester.pumpAndSettle();
      expect(find.text('Search Results'), findsOneWidget);
      expect(
        find.descendant(of: find.byType(Card), matching: find.text('Lagori')),
        findsOneWidget,
      );
      expect(find.text('Pallanguzhi'), findsNothing);

      // Clear search and navigate to Games screen via Explore CTA
      await tester.tap(find.byTooltip('Clear search'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Explore Games'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byType(AppBar),
          matching: find.text('Traditional Games'),
        ),
        findsOneWidget,
      );
      expect(find.text('Showing 10 of 10 traditional games'), findsOneWidget);

      // Tap Pallanguzhi card to open full GameDetailsScreen
      await tester.tap(find.text('Pallanguzhi').first);
      await tester.pumpAndSettle();
      expect(find.byType(GameDetailsScreen), findsOneWidget);
      expect(find.text('Game Introduction'), findsOneWidget);
      expect(find.text('Origin'), findsOneWidget);
      expect(find.text('Players'), findsOneWidget);
      expect(find.text('How to Play Pallanguzhi'), findsOneWidget);

      // Open HowToPlayScreen from GameDetailsScreen
      await tester.tap(find.text('How to Play Pallanguzhi'));
      await tester.pumpAndSettle();
      expect(find.byType(HowToPlayScreen), findsOneWidget);
      expect(find.text('Step-by-Step Guide'), findsOneWidget);
      expect(find.text('0/6 done'), findsOneWidget);
      expect(find.text('Step 1'), findsOneWidget);

      // Return to GameDetailsScreen
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.byType(GameDetailsScreen), findsOneWidget);

      // Scroll down to verify History, Required Materials, and Next game navigation
      final detailsScrollable = find
          .descendant(
            of: find.byType(CustomScrollView),
            matching: find.byType(Scrollable),
          )
          .first;
      await tester.scrollUntilVisible(
        find.text('History'),
        200,
        scrollable: detailsScrollable,
      );
      expect(find.text('History'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Required Materials'),
        250,
        scrollable: detailsScrollable,
      );
      expect(find.text('Required Materials'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Carved wooden board (14 pits)'),
        250,
        scrollable: detailsScrollable,
      );
      expect(find.text('Carved wooden board (14 pits)'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Kabaddi'),
        250,
        scrollable: detailsScrollable,
      );
      await tester.tap(find.text('Kabaddi'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byType(SliverAppBar),
          matching: find.text('Kabaddi'),
        ),
        findsOneWidget,
      );
      expect(find.text('Teams (7v7)'), findsOneWidget);

      // Return to GamesScreen via Back button
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.byType(GamesScreen), findsOneWidget);

      // Verify all 5 bottom navigation destinations
      for (final tab in ['Home', 'Games', 'Favourite', 'Quiz', 'Profile']) {
        expect(
          find.descendant(of: navBar, matching: find.text(tab)),
          findsOneWidget,
        );
      }

      // Switch across Favourite, Quiz, and Profile tabs
      await tester.tap(
        find.descendant(of: navBar, matching: find.text('Favourite')),
      );
      await tester.pumpAndSettle();
      expect(find.text('No favourite games yet'), findsOneWidget);

      await tester.tap(
        find.descendant(of: navBar, matching: find.text('Quiz')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Traditional Games Quiz'), findsOneWidget);

      await tester.tap(
        find.descendant(of: navBar, matching: find.text('Profile')),
      );
      await tester.pumpAndSettle();
      expect(find.text('SCORELY Explorer'), findsOneWidget);
      expect(find.text('Quiz Performance'), findsOneWidget);
    },
  );

  testWidgets('GamesScreen displays all 10 traditional games with filters and grid toggle', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const GamesScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final expectedGames = [
      'Pallanguzhi',
      'Kabaddi',
      'Kho-Kho',
      'Gilli Danda',
      'Lagori',
      'Uriyadi',
      'Paramapadham',
      'Dayakattai',
      'Bambaram',
      'Silambam',
    ];

    expect(TraditionalGamesCatalog.all.length, 10);
    expect(find.text('Showing 10 of 10 traditional games'), findsOneWidget);

    final gamesList = find.byType(ListView).last;
    final gamesScrollable = find
        .descendant(of: gamesList, matching: find.byType(Scrollable))
        .first;

    for (final name in expectedGames) {
      await tester.scrollUntilVisible(
        find.text(name),
        350,
        scrollable: gamesScrollable,
      );
      expect(find.text(name), findsOneWidget);
    }

      // Verify rich card metadata, instructions, rules, and scoring exist for every game
      for (final game in TraditionalGamesCatalog.all) {
        expect(game.summary, isNotEmpty);
        expect(game.history, isNotEmpty);
        expect(game.origin, isNotEmpty);
        expect(game.playersLabel, isNotEmpty);
        expect(game.materials, isNotEmpty);
        expect(game.howToPlaySteps.length, greaterThanOrEqualTo(5));
        expect(game.rules.length, greaterThanOrEqualTo(4));
        expect(game.regulations.length, greaterThanOrEqualTo(3));
        expect(game.scoringMethod, isNotEmpty);
        expect(game.pointCalculations.length, greaterThanOrEqualTo(3));
        expect(game.winningRule, isNotEmpty);
        expect(game.playTip, isNotEmpty);
      }

    // Toggle to grid view
    await tester.tap(find.byTooltip('Switch to grid view'));
    await tester.pumpAndSettle();
    expect(find.byType(GridView), findsOneWidget);

    // Verify Indoor (3) / Outdoor (7) classification
    expect(TraditionalGamesCatalog.indoor.length, 3);
    expect(TraditionalGamesCatalog.outdoor.length, 7);

    // Filter by Indoor games via SegmentedButton
    await tester.tap(find.text('Indoor (3)'));
    await tester.pumpAndSettle();
    expect(find.text('Showing 3 of 10 traditional games'), findsOneWidget);

    // Filter by Outdoor games via SegmentedButton
    await tester.tap(find.text('Outdoor (7)'));
    await tester.pumpAndSettle();
    expect(find.text('Showing 7 of 10 traditional games'), findsOneWidget);

    // Filter by Martial Art category (Silambam)
    await tester.drag(find.byType(ListView).first, const Offset(-300, 0));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Martial Art'));
    await tester.pumpAndSettle();
    expect(find.text('Showing 1 of 10 traditional games'), findsOneWidget);
    expect(find.text('Silambam'), findsOneWidget);
  });

  testWidgets('GameCard displays intro, history, origin, players, and materials', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final game = TraditionalGamesCatalog.all.first; // Pallanguzhi

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: GameCard(game: game, number: 1, onTap: () {}),
            ),
          ),
        ),
      ),
    );

    expect(find.text('Pallanguzhi'), findsOneWidget);
    expect(find.text('Indoor'), findsOneWidget);
    expect(find.text('Origin: Tamil Nadu'), findsOneWidget);
    expect(find.text('Players: 2 Players'), findsOneWidget);
    expect(find.text('Introduction'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Required Materials'), findsOneWidget);
    expect(find.text('Carved wooden board (14 pits)'), findsOneWidget);
    expect(find.text('Cowrie shells or tamarind seeds'), findsOneWidget);
  });

  testWidgets('HowToPlayScreen toggles step checklist and resets cleanly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const HowToPlayScreen(gameId: 'kabaddi'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('How to Play'), findsOneWidget);
    expect(find.text('0/6 done'), findsOneWidget);

    await tester.tap(find.text('Step 1'));
    await tester.pumpAndSettle();
    expect(find.text('1/6 done'), findsOneWidget);

    await tester.tap(find.byTooltip('Reset checklist'));
    await tester.pumpAndSettle();
    expect(find.text('0/6 done'), findsOneWidget);
  });

  testWidgets('HowToPlayScreen handles unknown game ID gracefully', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const HowToPlayScreen(gameId: 'unknown-game'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Guide Not Found'), findsOneWidget);
    expect(find.text('Browse All Games'), findsOneWidget);
  });

  testWidgets('GameDetailsScreen handles unknown game ID gracefully', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const GameDetailsScreen(gameId: 'unknown-game'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Game Not Found'), findsOneWidget);
    expect(find.text('Browse All Games'), findsOneWidget);
  });

  testWidgets('RulesScreen displays rules and regulations for all 10 games', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const RulesScreen(initialGameId: 'pallanguzhi'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Rules & Regulations'), findsOneWidget);
    expect(find.text('Showing rules for 10 of 10 games'), findsOneWidget);
    expect(find.text('Official Rules'), findsOneWidget);
    expect(find.text('Regulations & Fair Play'), findsOneWidget);

    // Search for Silambam rules
    await tester.enterText(find.byType(TextField), 'Silambam');
    await tester.pumpAndSettle();
    expect(find.text('Showing rules for 1 of 10 games'), findsOneWidget);
    final silambamCardTitle = find.descendant(
      of: find.byType(Card),
      matching: find.text('Silambam'),
    );
    expect(silambamCardTitle, findsOneWidget);

    // Expand Silambam card
    await tester.tap(silambamCardTitle);
    await tester.pumpAndSettle();
    expect(find.text('Official Rules'), findsOneWidget);
    expect(find.text('Regulations & Fair Play'), findsOneWidget);

    // Clear search and verify Collapse All / Expand All toggle
    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Expand all'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Collapse all'), findsOneWidget);
  });

  testWidgets('ScoringScreen displays scoring methods, points, and winning rules', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const ScoringScreen(initialGameId: 'kabaddi'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Scoring Guide'), findsOneWidget);
    expect(find.text('Showing scoring for 10 of 10 games'), findsOneWidget);

    // Scroll to Kabaddi card which is pre-expanded
    final listScrollable = find
        .descendant(
          of: find.byType(ListView).last,
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.text('Scoring Method'),
      200,
      scrollable: listScrollable,
    );
    expect(find.text('Scoring Method'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Point Calculations'),
      200,
      scrollable: listScrollable,
    );
    expect(find.text('Point Calculations'), findsOneWidget);
    expect(find.text('All-Out (Lona)'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Winning Condition'),
      200,
      scrollable: listScrollable,
    );
    expect(find.text('Winning Condition'), findsOneWidget);

    // Filter to Dayakattai
    await tester.enterText(find.byType(TextField), 'Dayakattai');
    await tester.pumpAndSettle();
    expect(find.text('Showing scoring for 1 of 10 games'), findsOneWidget);
    final dayaCardTitle = find.descendant(
      of: find.byType(Card),
      matching: find.text('Dayakattai'),
    );
    expect(dayaCardTitle, findsOneWidget);
    await tester.tap(dayaCardTitle);
    await tester.pumpAndSettle();
    expect(find.text('Both Blank (0 + 0)'), findsOneWidget);
  });

  testWidgets('ScoreCalculatorScreen calculates points, undo, reset, and game switch', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const ScoreCalculatorScreen(initialGameId: 'kabaddi'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Score Calculator'), findsOneWidget);
    expect(find.text('Kabaddi Scoreboard'), findsOneWidget);
    expect(
      find.text('Match ready — tap any scoring action below'),
      findsOneWidget,
    );

    // Add Touch Point (+1) and Super Tackle (+2) to Team A -> 3 pts
    await tester.tap(find.text('Touch Point (+1)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Super Tackle (+2)'));
    await tester.pumpAndSettle();
    expect(find.text('Team A leads by 3 pts'), findsOneWidget);

    // Undo Super Tackle -> Team A back to 1 pt
    await tester.tap(find.byTooltip('Undo last score'));
    await tester.pumpAndSettle();
    expect(find.text('Team A leads by 1 pts'), findsOneWidget);

    // Switch to Team B and tie with Touch Point (+1)
    await tester.tap(find.text('Team B').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Touch Point (+1)'));
    await tester.pumpAndSettle();
    expect(find.text('Scores tied at 1 pts'), findsOneWidget);

    // Reset scores
    await tester.tap(find.byTooltip('Reset scores'));
    await tester.pumpAndSettle();
    expect(
      find.text('Match ready — tap any scoring action below'),
      findsOneWidget,
    );

    // Switch to Pallanguzhi game chip
    await tester.tap(find.widgetWithText(ChoiceChip, 'Pallanguzhi'));
    await tester.pumpAndSettle();
    expect(find.text('Pallanguzhi Scoreboard'), findsOneWidget);
    await tester.tap(find.text('Pasu Bonus (+4)'));
    await tester.pumpAndSettle();
    expect(find.text('Player 1 leads by 4 seeds'), findsOneWidget);
  });

  testWidgets('CulturalHeritageScreen displays history, pillars, festivals, and stories', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const CulturalHeritageScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Cultural Heritage'), findsOneWidget);
    expect(find.text('Living Heritage'), findsOneWidget);
    expect(find.text('Tamil Nadu Spotlight'), findsOneWidget);

    final heritageScrollable = find
        .descendant(
          of: find.byType(ListView).first,
          matching: find.byType(Scrollable),
        )
        .first;

    for (final heading in [
      'Journey Through History',
      'Why These Games Matter',
      'Community & Togetherness',
      'Festivals & Traditions',
      'Heritage Stories (10 Games)',
      'Explore All 10 Traditional Games',
    ]) {
      await tester.scrollUntilVisible(
        find.text(heading),
        300,
        scrollable: heritageScrollable,
      );
      expect(find.text(heading), findsOneWidget);
    }
  });

  testWidgets('TamilNaduGamesScreen highlights all 5 Tamil Nadu games and background', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const TamilNaduGamesScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Tamil Nadu Games'), findsOneWidget);
    expect(find.text('Tamil Nadu Traditional Games'), findsOneWidget);
    expect(find.text('Cultural Background'), findsOneWidget);

    final listScrollable = find
        .descendant(
          of: find.byType(ListView).first,
          matching: find.byType(Scrollable),
        )
        .first;

    for (final name in [
      'Pallanguzhi',
      'Dayakattai',
      'Uriyadi',
      'Bambaram',
      'Silambam',
    ]) {
      await tester.scrollUntilVisible(
        find.text(name),
        350,
        scrollable: listScrollable,
      );
      expect(find.text(name), findsAtLeastNWidgets(1));
    }

    await tester.scrollUntilVisible(
      find.text('Companion Classic'),
      300,
      scrollable: listScrollable,
    );
    expect(find.text('Companion Classic'), findsOneWidget);
  });

  testWidgets('InterestingFactsScreen rotates spotlight, searches, and filters facts', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const InterestingFactsScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Interesting Facts'), findsOneWidget);
    expect(find.text('DID YOU KNOW? • 1/12'), findsOneWidget);
    expect(find.text('Showing 12 of 12 facts'), findsOneWidget);

    // Rotate spotlight card
    await tester.tap(find.text('Next Fact'));
    await tester.pumpAndSettle();
    expect(find.text('DID YOU KNOW? • 2/12'), findsOneWidget);

    // Filter by search query
    await tester.enterText(find.byType(TextField), 'Sangam');
    await tester.pumpAndSettle();
    expect(find.text('Showing 1 of 12 facts'), findsOneWidget);
    expect(find.text('Chronicled in Sangam Tamil Poetry'), findsOneWidget);
    expect(find.text('Historical Context'), findsOneWidget);

    // Clear search and filter by Global Impact category
    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilterChip, 'Global Impact'));
    await tester.pumpAndSettle();
    expect(find.text('Showing 2 of 12 facts'), findsOneWidget);
  });

  test('TraditionalGamesCatalog.searchByName ranks exact, prefix, and alias matches', () {
    final exact = TraditionalGamesCatalog.searchByName('Kabaddi');
    expect(exact.first.id, 'kabaddi');

    final prefix = TraditionalGamesCatalog.searchByName('Pa');
    expect(prefix.map((g) => g.id), containsAll(['pallanguzhi', 'paramapadham']));

    final alias = TraditionalGamesCatalog.searchByName('Seven Stones');
    expect(alias.map((g) => g.id), contains('lagori'));

    final tamil = TraditionalGamesCatalog.searchByName('சிலம்பம்');
    expect(tamil.map((g) => g.id), contains('silambam'));

    final empty = TraditionalGamesCatalog.searchByName('nonexistentgame');
    expect(empty, isEmpty);
  });

  testWidgets('SearchScreen filters by name, alias, empty state, and saves recent searches', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const SearchScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Search Games'), findsOneWidget);
    expect(find.text('All Traditional Games (10)'), findsOneWidget);

    // Search by alternate name (Seven Stones -> Lagori)
    await tester.enterText(find.byType(TextField), 'Seven Stones');
    await tester.pumpAndSettle();
    expect(find.text('1 match for "Seven Stones"'), findsOneWidget);
    expect(find.text('Also known as: Seven Stones'), findsOneWidget);

    // Submit query to save into Recent Searches
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();

    // Verify empty state for unknown name
    await tester.enterText(find.byType(TextField), 'Chess');
    await tester.pumpAndSettle();
    expect(find.text('No games matched "Chess"'), findsOneWidget);

    // Clear search and confirm Recent Searches displays saved query
    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('Recent Searches'), findsOneWidget);
    expect(find.widgetWithText(InputChip, 'Seven Stones'), findsOneWidget);
  });

  testWidgets('Favourites persist in local storage and render on FavouritesScreen', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final game = TraditionalGamesCatalog.byId('pallanguzhi')!;

    // Toggle favourite on GameCard
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: GameCard(game: game, number: 1, onTap: () {}),
            ),
          ),
        ),
      ),
    );

    expect(find.byTooltip('Add to favourites'), findsOneWidget);
    await tester.tap(find.byTooltip('Add to favourites'));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Remove from favourites'), findsOneWidget);
    expect(
      prefs.getStringList(AppConstants.storageFavouriteGamesKey),
      contains('pallanguzhi'),
    );

    // Rebuild fresh FavouritesScreen from persisted SharedPreferences
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const FavouritesScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Favourites (1)'), findsOneWidget);
    expect(find.text('Pallanguzhi'), findsOneWidget);

    // Remove favourite and verify empty state
    await tester.tap(find.byTooltip('Remove from favourites'));
    await tester.pumpAndSettle();

    expect(find.text('No favourite games yet'), findsOneWidget);
    expect(
      prefs.getStringList(AppConstants.storageFavouriteGamesKey),
      isEmpty,
    );
  });

  test('TraditionalGamesQuizBank has 12 valid 4-option MCQs', () {
    expect(TraditionalGamesQuizBank.all.length, 12);
    for (final q in TraditionalGamesQuizBank.all) {
      expect(q.options.length, 4);
      expect(q.options.toSet().length, 4);
      expect(q.correctIndex, inInclusiveRange(0, 3));
      expect(q.explanation, isNotEmpty);
    }
  });

  test('QuizResult.fromAnswers automatically calculates marks, grade, and verdict', () {
    final questions = TraditionalGamesQuizBank.all.take(4).toList();
    final answers = <int, int>{
      0: questions[0].correctIndex,
      1: questions[1].correctIndex,
      2: questions[2].correctIndex,
      3: (questions[3].correctIndex + 1) % 4,
    };

    final result = QuizResult.fromAnswers(
      questions: questions,
      selectedAnswers: answers,
      marksPerQuestion: 2,
      isNewBest: true,
    );

    expect(result.correctCount, 3);
    expect(result.wrongCount, 1);
    expect(result.unansweredCount, 0);
    expect(result.marksObtained, 6);
    expect(result.totalMarks, 8);
    expect(result.percentage, 75.0);
    expect(result.grade, 'B');
    expect(result.passed, isTrue);
    expect(result.finalVerdict, 'Cultural Scholar');

    final failed = QuizResult.fromAnswers(
      questions: questions,
      selectedAnswers: {0: (questions[0].correctIndex + 1) % 4},
    );
    expect(failed.correctCount, 0);
    expect(failed.wrongCount, 1);
    expect(failed.unansweredCount, 3);
    expect(failed.passed, isFalse);
    expect(failed.grade, 'D');
  });

  testWidgets('QuizScreen walks through questions, feedback, results, and best score', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const QuizScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Traditional Games Quiz'), findsOneWidget);
    expect(find.text('4 Options Each'), findsOneWidget);

    await tester.tap(find.text('Start Quiz'));
    await tester.pumpAndSettle();

    final questions = TraditionalGamesQuizBank.all;
    expect(find.text('Question 1 of 12'), findsOneWidget);

    // Answer Q1 correctly (14 pits)
    await tester.tap(find.text(questions[0].correctAnswer));
    await tester.pumpAndSettle();
    expect(find.text('Correct Answer!'), findsOneWidget);
    expect(find.text('Score: 1'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Next Question'),
      250,
      scrollable: find
          .descendant(
            of: find.byType(ListView).first,
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.tap(find.text('Next Question'));
    await tester.pumpAndSettle();

    // Answer Q2 incorrectly (Dayakattai instead of Paramapadham)
    expect(find.text('Question 2 of 12'), findsOneWidget);
    await tester.tap(find.text('Dayakattai'));
    await tester.pumpAndSettle();
    expect(find.text('Not quite right'), findsOneWidget);
    expect(find.text('Score: 1'), findsOneWidget);

    // Finish remaining questions cleanly to verify Results + persisted best score
    for (var i = 1; i < questions.length; i++) {
      final isLast = i == questions.length - 1;
      final buttonLabel = isLast ? 'View Results' : 'Next Question';
      await tester.scrollUntilVisible(
        find.text(buttonLabel),
        250,
        scrollable: find
            .descendant(
              of: find.byType(ListView).first,
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.tap(find.text(buttonLabel));
      await tester.pumpAndSettle();

      if (!isLast) {
        await tester.tap(find.text(questions[i + 1].correctAnswer));
        await tester.pumpAndSettle();
      }
    }

    expect(find.text('Quiz Result'), findsOneWidget);
    expect(find.text('Final Result'), findsOneWidget);
    expect(find.text('NEW BEST SCORE!'), findsOneWidget);
    expect(find.text('11 / 12'), findsOneWidget);
    expect(find.text('Heritage Champion'), findsOneWidget);
    expect(prefs.getInt(AppConstants.storageBestQuizScoreKey), 11);

    final resultScrollable = find
        .descendant(
          of: find.byType(ListView).first,
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.text('Correct Answers Review'),
      200,
      scrollable: resultScrollable,
    );
    expect(find.text('Correct Answers Review'), findsOneWidget);
    expect(find.text('Correct'), findsOneWidget);
    expect(find.text('Wrong'), findsOneWidget);

    // Restart quiz via AppBar action and confirm score resets to Question 1
    await tester.tap(find.byTooltip('Restart quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 12'), findsOneWidget);
    expect(find.text('Score: 0'), findsOneWidget);
  });

  testWidgets('ProfileScreen displays user info, favourites, quiz stats, and edits profile', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
    );
    await container.read(favouriteGamesProvider.notifier).toggle('pallanguzhi');
    await container.read(bestQuizScoreProvider.notifier).recordScore(11);
    await container.read(quizHistoryProvider.notifier).recordAttempt(
          QuizAttemptRecord(
            marksObtained: 11,
            totalMarks: 12,
            correctCount: 11,
            wrongCount: 1,
            grade: 'A+',
            verdict: 'Heritage Champion',
            playedAt: DateTime(2026, 12, 26),
          ),
        );

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.light,
          home: const ProfileScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('SCORELY Explorer'), findsOneWidget);
    expect(find.text('Tamil Nadu, India'), findsOneWidget);
    expect(find.text('Quiz Performance'), findsOneWidget);
    expect(find.text('92%'), findsOneWidget);

    final profileScrollable = find
        .descendant(
          of: find.byType(ListView).first,
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.text('Heritage Champion'),
      200,
      scrollable: profileScrollable,
    );
    expect(find.text('Heritage Champion'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Favourite Games'),
      250,
      scrollable: profileScrollable,
    );
    expect(find.text('Favourite Games'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Pallanguzhi'),
      200,
      scrollable: profileScrollable,
    );
    expect(find.text('Pallanguzhi'), findsOneWidget);

    // Edit profile info and confirm persistence
    await tester.tap(find.byTooltip('Edit profile'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Jamuna Devi');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(container.read(userProfileProvider).name, 'Jamuna Devi');
    expect(prefs.getString(AppConstants.storageUserNameKey), 'Jamuna Devi');

    container.dispose();
  });

  testWidgets('Home screen navigation drawer opens and shows menu items', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
        ],
        child: const ScorelyApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 2800));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();

    final drawer = find.byType(Drawer);
    final drawerScrollable = find
        .descendant(of: drawer, matching: find.byType(Scrollable))
        .first;

    expect(drawer, findsOneWidget);
    for (final label in [
      'Search Games',
      'Favourite Games',
      'Rules & Regulations',
      'Scoring Guide',
      'Score Calculator',
      'Cultural Heritage',
      'Tamil Nadu Games',
      'Interesting Facts',
      'Games Quiz',
      'Profile',
      'Analytics',
      'Settings',
      'About SCORELY',
    ]) {
      final item = find.descendant(of: drawer, matching: find.text(label));
      await tester.scrollUntilVisible(
        item,
        120,
        scrollable: drawerScrollable,
      );
      expect(item, findsOneWidget);
    }
  });

  testWidgets('AnalyticsScreen renders live game chart and quiz stats', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const AnalyticsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Insights & Analytics'), findsOneWidget);
    expect(find.text('Indoor vs Outdoor Games'), findsOneWidget);
    expect(find.text('Indoor (3)'), findsOneWidget);
    expect(find.text('Outdoor (7)'), findsOneWidget);

    final scroll = find
        .descendant(
          of: find.byType(ListView).first,
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.text('Games by Category'),
      200,
      scrollable: scroll,
    );
    expect(find.text('Games by Category'), findsOneWidget);
  });

  test('AppTheme configures orange, green, cream, and brown Material 3 themes', () {
    final light = AppTheme.light;
    final dark = AppTheme.dark;

    expect(light.useMaterial3, isTrue);
    expect(light.colorScheme.primary, AppColors.orange);
    expect(light.colorScheme.secondary, AppColors.green);
    expect(light.colorScheme.surface, AppColors.cream);
    expect(light.colorScheme.onSurface, AppColors.brownEspresso);
    expect(light.extension<ScorelyColorTokens>(), isNotNull);

    expect(dark.useMaterial3, isTrue);
    expect(dark.colorScheme.primary, AppColors.orangeDark);
    expect(dark.colorScheme.secondary, AppColors.greenDark);
    expect(dark.colorScheme.surface, AppColors.brownNight);
    expect(dark.colorScheme.onSurface, AppColors.brownTextLight);
    expect(dark.extension<ScorelyColorTokens>(), isNotNull);
  });

  testWidgets('ScorelyLogo renders bundled emblem asset and wordmark', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const Scaffold(
          body: Center(
            child: ScorelyLogo(
              size: 72,
              useCardBackground: true,
              showWordmark: true,
            ),
          ),
        ),
      ),
    );

    expect(find.byType(Image), findsOneWidget);
    expect(find.text(AppConstants.appName), findsOneWidget);
  });

  test('GradeCalculator converts percentages to grades and GPA', () {
    expect(GradeCalculator.percentage(45, 50), 90.0);
    expect(GradeCalculator.percentage(10, 0), 0.0);
    expect(GradeCalculator.letterGrade(95), 'A');
    expect(GradeCalculator.letterGrade(84), 'B');
    expect(GradeCalculator.letterGrade(55), 'F');
    expect(GradeCalculator.gradePoints(95), 4.0);
    expect(GradeCalculator.gradePoints(95, scale: 10.0), 10.0);
  });
}
