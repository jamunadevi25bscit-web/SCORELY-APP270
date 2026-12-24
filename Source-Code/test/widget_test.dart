import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:scorely/app.dart';
import 'package:scorely/core/utils/grade_calculator.dart';
import 'package:scorely/providers/app_providers.dart';

void main() {
  testWidgets('SCORELY boots on Dashboard and navigates across tabs', (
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
