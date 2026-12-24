import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_icons.dart';

/// Placeholder screen for grade distributions, trends, and GPA analytics.
class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Analytics')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                AppIcons.analytics,
                size: 48,
                color: colorScheme.secondary,
              ),
              const SizedBox(height: 12),
              Text('Performance Insights', style: textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(
                'Score trends, grade breakdown charts, and GPA tracking will appear here.',
                style: textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
