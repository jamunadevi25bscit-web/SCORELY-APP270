import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_icons.dart';

/// Placeholder screen for managing academic subjects and courses.
class SubjectsScreen extends StatelessWidget {
  const SubjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Subjects')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                AppIcons.subjects,
                size: 48,
                color: colorScheme.primary,
              ),
              const SizedBox(height: 12),
              Text('Your Subjects', style: textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(
                'Course management and quiz score entry will be implemented here.',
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
