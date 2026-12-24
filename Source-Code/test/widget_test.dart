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
  testWidgets('SCORELY shows splash screen then navigates to Dashboard and tabs', (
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
    await tester.pump(const Duration(milliseconds: 1700));

    expect(find.byType(Image), findsOneWidget);
    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text('Discover. Play. Preserve.'), findsOneWidget);

    // Let splash timer complete and transition to Dashboard
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pumpAndSettle();

    final navBar = find.byType(NavigationBar);

    expect(find.text('Welcome to SCORELY'), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Dashboard')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Subjects')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Analytics')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Settings')), findsOneWidget);

    await tester.tap(find.descendant(of: navBar, matching: find.text('Subjects')));
    await tester.pumpAndSettle();
    expect(find.text('Your Subjects'), findsOneWidget);

    await tester.tap(find.descendant(of: navBar, matching: find.text('Analytics')));
    await tester.pumpAndSettle();
    expect(find.text('Performance Insights'), findsOneWidget);

    await tester.tap(find.descendant(of: navBar, matching: find.text('Settings')));
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsOneWidget);
    expect(find.text('Theme Palette'), findsOneWidget);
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
