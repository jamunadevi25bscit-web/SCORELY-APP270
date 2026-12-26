import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import 'models/quiz_questions.dart';
import 'models/quiz_result.dart';

/// Displays calculated quiz score, correct answers, total marks, final result,
/// detailed answer key review, and a restart action.
class QuizResultView extends StatelessWidget {
  const QuizResultView({
    super.key,
    required this.result,
    required this.onRestart,
  });

  final QuizResult result;
  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = context.scorelyColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final pct = result.percentage;
    final statusColor =
        result.passed ? tokens.greenAccent : colorScheme.error;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      children: [
        // Final result hero card
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: statusColor.withValues(alpha: isDark ? 0.55 : 0.35),
            ),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [
                      result.passed
                          ? const Color(0xFF1F422D)
                          : const Color(0xFF4A2218),
                      const Color(0xFF2B2218),
                      const Color(0xFF472814),
                    ]
                  : [
                      result.passed
                          ? const Color(0xFFD9F0E1)
                          : const Color(0xFFFADAD4),
                      const Color(0xFFFAF3E3),
                      const Color(0xFFFFE6CE),
                    ],
            ),
          ),
          child: Column(
            children: [
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.16),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  result.passed ? AppIcons.trophy : AppIcons.refresh,
                  size: 36,
                  color: result.passed ? tokens.orangeAccent : statusColor,
                ),
              ),
              const SizedBox(height: 12),
              if (result.isNewBest)
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.primary,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    'NEW BEST SCORE!',
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.onPrimary,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              Text(
                'Final Result',
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                result.finalVerdict,
                style: textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                '${result.marksObtained} / ${result.totalMarks}',
                style: textTheme.displayMedium?.copyWith(
                  color: colorScheme.primary,
                ),
              ),
              Text(
                'Total Marks • ${pct.round()}% • Grade ${result.grade}',
                style: textTheme.titleSmall?.copyWith(
                  color: statusColor,
                ),
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: (pct / 100).clamp(0.0, 1.0),
                  minHeight: 8,
                  color: statusColor,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                result.summaryMessage,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.88),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => context.go(AppRoutes.games),
                      icon: const Icon(AppIcons.explore, size: 18),
                      label: const Text('Explore Games'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: onRestart,
                      icon: const Icon(AppIcons.refresh, size: 18),
                      label: const Text('Restart Quiz'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Score breakdown stat tiles
        Row(
          children: [
            Expanded(
              child: _ResultStatCard(
                label: 'Correct',
                value: '${result.correctCount}',
                icon: AppIcons.checkCircle,
                color: colorScheme.secondary,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _ResultStatCard(
                label: 'Wrong',
                value: '${result.wrongCount}',
                icon: AppIcons.close,
                color: colorScheme.error,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _ResultStatCard(
                label: 'Best Marks',
                value: '${result.bestMarks}/${result.totalMarks}',
                icon: AppIcons.trophy,
                color: colorScheme.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Detailed Correct Answers Review
        Row(
          children: [
            Text('Correct Answers Review', style: textTheme.titleLarge),
            const Spacer(),
            Text(
              '${result.totalQuestions} Qs',
              style: textTheme.bodySmall,
            ),
          ],
        ),
        const SizedBox(height: 10),
        for (var i = 0; i < result.totalQuestions; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          _ReviewAnswerCard(
            number: i + 1,
            question: result.questions[i],
            selectedIndex: result.selectedAnswers[i],
            marksPerQuestion: result.marksPerQuestion,
          ),
        ],
        const SizedBox(height: 20),

        // Bottom Restart CTA
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: onRestart,
            icon: const Icon(AppIcons.refresh, size: 20),
            label: const Text('Restart Quiz & Try Again'),
          ),
        ),
      ],
    );
  }
}

/// Standalone route screen rendering a [QuizResult] passed via navigation.
class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({super.key, this.result});

  final QuizResult? result;

  @override
  Widget build(BuildContext context) {
    final resolved = result;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(AppIcons.arrowBack),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.quiz);
            }
          },
        ),
        title: const Text('Quiz Result'),
        actions: [
          IconButton(
            tooltip: 'Restart quiz',
            icon: const Icon(AppIcons.refresh),
            onPressed: () => context.go(AppRoutes.quiz),
          ),
        ],
      ),
      body: resolved == null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      AppIcons.quiz,
                      size: 48,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No quiz result yet',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Complete the Traditional Games Quiz to view your score and final result.',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: () => context.go(AppRoutes.quiz),
                      icon: const Icon(AppIcons.play, size: 19),
                      label: const Text('Start Quiz'),
                    ),
                  ],
                ),
              ),
            )
          : QuizResultView(
              result: resolved,
              onRestart: () => context.go(AppRoutes.quiz),
            ),
    );
  }
}

class _ResultStatCard extends StatelessWidget {
  const _ResultStatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 6),
            Text(
              value,
              style: textTheme.titleLarge?.copyWith(color: color),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(label, style: textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}

class _ReviewAnswerCard extends StatelessWidget {
  const _ReviewAnswerCard({
    required this.number,
    required this.question,
    required this.selectedIndex,
    required this.marksPerQuestion,
  });

  final int number;
  final QuizQuestion question;
  final int? selectedIndex;
  final int marksPerQuestion;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isCorrect = selectedIndex == question.correctIndex;
    final accent = isCorrect ? colorScheme.secondary : colorScheme.error;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              isCorrect ? AppIcons.checkCircle : AppIcons.close,
              color: accent,
              size: 22,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          'Q$number. ${question.question}',
                          style: textTheme.titleSmall,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          isCorrect ? '+$marksPerQuestion' : '0',
                          style: textTheme.labelSmall?.copyWith(color: accent),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Correct answer: ${question.correctAnswer}',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.secondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (!isCorrect)
                    Text(
                      selectedIndex != null
                          ? 'Your answer: ${question.options[selectedIndex!]}'
                          : 'Your answer: Not answered',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.error,
                      ),
                    ),
                  const SizedBox(height: 4),
                  Text(
                    question.explanation,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.38,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
