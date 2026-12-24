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
      final listView = find.byType(ListView).first;
      await tester.scrollUntilVisible(
        find.text('Featured Games'),
        200,
        scrollable: find
            .descendant(of: listView, matching: find.byType(Scrollable))
            .first,
      );
      expect(find.text('Featured Games'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Pallanguzhi'),
        200,
        scrollable: find
            .descendant(of: listView, matching: find.byType(Scrollable))
            .first,
      );
      expect(find.text('Pallanguzhi'), findsOneWidget);

      // Scroll back to top for search and Explore CTA checks
      await tester.drag(listView, const Offset(0, 600));
      await tester.pumpAndSettle();

      expect(
        find.descendant(of: navBar, matching: find.text('Home')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: navBar, matching: find.text('Explore')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: navBar, matching: find.text('Analytics')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: navBar, matching: find.text('Settings')),
        findsOneWidget,
      );

      // Test live search filtering
      await tester.enterText(find.byType(TextField), 'Pachisi');
      await tester.pumpAndSettle();
      expect(find.text('Search Results'), findsOneWidget);
      expect(
        find.descendant(of: find.byType(Card), matching: find.text('Pachisi')),
        findsOneWidget,
      );
      expect(find.text('Pallanguzhi'), findsNothing);

      // Clear search and test Explore button navigation
      await tester.tap(find.byTooltip('Clear search'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Explore Games'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byType(AppBar),
          matching: find.text('Explore Games'),
        ),
        findsOneWidget,
      );
      expect(find.text('Pallanguzhi'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Kabaddi'),
        200,
        scrollable: find
            .descendant(
              of: find.byType(ListView).last,
              matching: find.byType(Scrollable),
            )
            .first,
      );
      expect(find.text('Kabaddi'), findsOneWidget);

      // Switch to Analytics and Settings tabs
      await tester.tap(
        find.descendant(of: navBar, matching: find.text('Analytics')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Performance Insights'), findsOneWidget);

      await tester.tap(
        find.descendant(of: navBar, matching: find.text('Settings')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Appearance'), findsOneWidget);
      expect(find.text('Theme Palette'), findsOneWidget);
    },
  );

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

    expect(find.byType(Drawer), findsOneWidget);
    expect(find.text('About SCORELY'), findsOneWidget);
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
