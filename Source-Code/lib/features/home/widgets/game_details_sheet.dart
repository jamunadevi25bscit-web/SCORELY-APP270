import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_icons.dart';
import '../../../data/models/traditional_game_model.dart';

/// Displays heritage details, player info, and summary for a [TraditionalGame].
Future<void> showGameDetailsSheet(
  BuildContext context,
  TraditionalGame game,
) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (sheetContext) {
      final textTheme = Theme.of(sheetContext).textTheme;
      final colorScheme = Theme.of(sheetContext).colorScheme;
      final accent = Color(game.accentHex);

      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: accent.withValues(alpha: 0.35)),
                    ),
                    child: Icon(
                      AppIcons.forGameCategory(game.category),
                      color: accent,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(game.name, style: textTheme.headlineSmall),
                        const SizedBox(height: 2),
                        Text(
                          '${game.origin} • ${game.categoryLabel}',
                          style: textTheme.bodySmall?.copyWith(color: accent),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(
                    avatar: const Icon(AppIcons.players, size: 16),
                    label: Text(game.playersLabel),
                  ),
                  Chip(
                    avatar: const Icon(AppIcons.grade, size: 16),
                    label: Text(game.difficulty),
                  ),
                  Chip(
                    avatar: const Icon(AppIcons.location, size: 16),
                    label: Text(game.origin),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text('About the Game', style: textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(game.summary, style: textTheme.bodyLarge),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: colorScheme.secondaryContainer.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: colorScheme.secondary.withValues(alpha: 0.25),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      AppIcons.historyEdu,
                      color: colorScheme.secondary,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        game.culturalNote,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => Navigator.of(sheetContext).pop(),
                  icon: const Icon(AppIcons.close, size: 18),
                  label: const Text('Close Preview'),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
