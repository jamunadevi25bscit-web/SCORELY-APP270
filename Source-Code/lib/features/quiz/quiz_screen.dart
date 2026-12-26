import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_icons.dart';
import '../../core/widgets/app_drawer.dart';
import '../../providers/app_providers.dart';
import 'models/quiz_questions.dart';

enum _QuizStage { intro, playing, results }

/// Interactive Traditional Games Quiz featuring multiple-choice questions
/// with four options, instant explanations, answer review, and best score.
class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  static const List<String> _optionLetters = ['A', 'B', 'C', 'D'];

  _QuizStage _stage = _QuizStage.intro;
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOptionIndex;
  bool _isNewBest = false;
  final Map<int, int> _answersByQuestion = <int, int>{};

  List<QuizQuestion> get _questions => TraditionalGamesQuizBank.all;

  void _startQuiz() {
    setState(() {
      _stage = _QuizStage.playing;
      _currentIndex = 0;
      _score = 0;
      _selectedOptionIndex = null;
      _isNewBest = false;
      _answersByQuestion.clear();
    });
  }

  void _selectOption(int optionIndex) {
    if (_selectedOptionIndex != null) return;
    final question = _questions[_currentIndex];
    final isCorrect = optionIndex == question.correctIndex;

    setState(() {
      _selectedOptionIndex = optionIndex;
      _answersByQuestion[_currentIndex] = optionIndex;
      if (isCorrect) {
        _score += 1;
      }
    });
  }

  Future<void> _nextStep() async {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex += 1;
        _selectedOptionIndex = null;
      });
      return;
    }

    final beatBest =
        await ref.read(bestQuizScoreProvider.notifier).recordScore(_score);
    if (!mounted) return;
    setState(() {
      _isNewBest = beatBest;
      _stage = _QuizStage.results;
    });
  }

  String _badgeLabel(double pct) {
    if (pct >= 90) return 'Heritage Champion';
    if (pct >= 70) return 'Cultural Scholar';
    if (pct >= 50) return 'Rising Explorer';
    return 'Curious Learner';
  }

  @override
  Widget build(BuildContext context) {
    final bestScore = ref.watch(bestQuizScoreProvider);

    return Scaffold(
      drawer: const AppDrawer(currentRoute: AppRoutes.quiz),
      appBar: AppBar(
        leading: Builder(
          builder: (drawerContext) => IconButton(
            tooltip: 'Open navigation menu',
            icon: const Icon(AppIcons.menu),
            onPressed: () => Scaffold.of(drawerContext).openDrawer(),
          ),
        ),
        title: const Text('Games Quiz'),
        actions: [
          if (_stage == _QuizStage.playing)
            IconButton(
              tooltip: 'Restart quiz',
              icon: const Icon(AppIcons.refresh),
              onPressed: _startQuiz,
            ),
        ],
      ),
      body: switch (_stage) {
        _QuizStage.intro => _buildIntro(context, bestScore),
        _QuizStage.playing => _buildQuestionView(context),
        _QuizStage.results => _buildResultsView(context, bestScore),
      },
    );
  }

  Widget _buildIntro(BuildContext context, int bestScore) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = context.scorelyColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final total = _questions.length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: tokens.orangeAccent.withValues(alpha: isDark ? 0.50 : 0.30),
            ),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [
                      const Color(0xFF472814),
                      const Color(0xFF2B2218),
                      const Color(0xFF1E3828),
                    ]
                  : [
                      const Color(0xFFFFE6CE),
                      const Color(0xFFFAF3E3),
                      const Color(0xFFD9F0E1),
                    ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: tokens.orangeAccent.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  AppIcons.quiz,
                  size: 32,
                  color: tokens.orangeAccent,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Traditional Games Quiz',
                style: textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Test your knowledge of India’s timeless board, dice, skill, martial, and outdoor games with $total multiple-choice questions.',
                style: textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.88),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _IntroChip(
                    icon: AppIcons.quiz,
                    label: '$total Questions',
                  ),
                  const _IntroChip(
                    icon: AppIcons.checkCircle,
                    label: '4 Options Each',
                  ),
                  const _IntroChip(
                    icon: AppIcons.lightbulb,
                    label: 'Instant Explanations',
                  ),
                ],
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _startQuiz,
                  icon: const Icon(AppIcons.play, size: 22),
                  label: const Text('Start Quiz'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                AppIcons.trophy,
                color: colorScheme.secondary,
              ),
            ),
            title: const Text('Your Best Score'),
            subtitle: Text(
              bestScore > 0
                  ? '$bestScore / $total (${((bestScore / total) * 100).round()}%)'
                  : 'Complete a quiz to set your high score',
            ),
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Topics Covered', style: textTheme.titleMedium),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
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
                  ]
                      .map(
                        (topic) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(10),
                            border:
                                Border.all(color: colorScheme.outlineVariant),
                          ),
                          child: Text(topic, style: textTheme.labelSmall),
                        ),
                      )
                      .toList(growable: false),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuestionView(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = context.scorelyColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final question = _questions[_currentIndex];
    final answered = _selectedOptionIndex != null;
    final isCorrect = _selectedOptionIndex == question.correctIndex;
    final progress = (_currentIndex + 1) / _questions.length;
    final isLastQuestion = _currentIndex == _questions.length - 1;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      children: [
        // Progress header
        Row(
          children: [
            Text(
              'Question ${_currentIndex + 1} of ${_questions.length}',
              style: textTheme.titleSmall?.copyWith(color: colorScheme.primary),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Score: $_score',
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSecondaryContainer,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(value: progress, minHeight: 7),
        ),
        const SizedBox(height: 18),

        // Question card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    question.topic.toUpperCase(),
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  question.question,
                  style: textTheme.headlineSmall?.copyWith(height: 1.32),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Four multiple-choice options
        for (var i = 0; i < question.options.length; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          _OptionTile(
            letter: _optionLetters[i],
            text: question.options[i],
            isSelected: _selectedOptionIndex == i,
            isCorrect: i == question.correctIndex,
            revealAnswer: answered,
            onTap: answered ? null : () => _selectOption(i),
          ),
        ],

        // Instant explanation feedback
        if (answered) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: (isCorrect
                      ? colorScheme.secondaryContainer
                      : colorScheme.errorContainer)
                  .withValues(alpha: isDark ? 0.65 : 0.85),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isCorrect ? tokens.greenAccent : colorScheme.error,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      isCorrect ? AppIcons.checkCircle : AppIcons.close,
                      color: isCorrect
                          ? colorScheme.secondary
                          : colorScheme.error,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      isCorrect ? 'Correct Answer!' : 'Not quite right',
                      style: textTheme.titleSmall?.copyWith(
                        color: isCorrect
                            ? colorScheme.onSecondaryContainer
                            : colorScheme.onErrorContainer,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  question.explanation,
                  style: textTheme.bodyMedium?.copyWith(
                    color: isCorrect
                        ? colorScheme.onSecondaryContainer
                        : colorScheme.onErrorContainer,
                    height: 1.4,
                  ),
                ),
                if (question.relatedGameId != null) ...[
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: () => context.push(
                      AppRoutes.gameDetailsPath(question.relatedGameId!),
                    ),
                    icon: const Icon(AppIcons.info, size: 16),
                    label: const Text('Learn More About This Game'),
                    style: TextButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _nextStep,
              icon: Icon(
                isLastQuestion ? AppIcons.trophy : AppIcons.arrowForward,
                size: 19,
              ),
              iconAlignment: IconAlignment.end,
              label: Text(isLastQuestion ? 'View Results' : 'Next Question'),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildResultsView(BuildContext context, int bestScore) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = context.scorelyColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final total = _questions.length;
    final percentage = total > 0 ? (_score / total) * 100 : 0.0;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: tokens.greenAccent.withValues(alpha: isDark ? 0.5 : 0.3),
            ),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [
                      const Color(0xFF1F422D),
                      const Color(0xFF2B2218),
                      const Color(0xFF472814),
                    ]
                  : [
                      const Color(0xFFD9F0E1),
                      const Color(0xFFFAF3E3),
                      const Color(0xFFFFE6CE),
                    ],
            ),
          ),
          child: Column(
            children: [
              Icon(
                AppIcons.trophy,
                size: 54,
                color: tokens.orangeAccent,
              ),
              const SizedBox(height: 10),
              if (_isNewBest)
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
                _badgeLabel(percentage),
                style: textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                '$_score / $total',
                style: textTheme.displayMedium?.copyWith(
                  color: colorScheme.primary,
                ),
              ),
              Text(
                '${percentage.round()}% Accuracy • Best: $bestScore / $total',
                style: textTheme.bodyMedium,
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
                      onPressed: _startQuiz,
                      icon: const Icon(AppIcons.refresh, size: 18),
                      label: const Text('Play Again'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text('Answer Review', style: textTheme.titleLarge),
        const SizedBox(height: 10),
        for (var i = 0; i < total; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          _ReviewCard(
            number: i + 1,
            question: _questions[i],
            selectedIndex: _answersByQuestion[i],
          ),
        ],
      ],
    );
  }
}

class _IntroChip extends StatelessWidget {
  const _IntroChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: colorScheme.primary),
          const SizedBox(width: 5),
          Text(
            label,
            style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurface),
          ),
        ],
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.letter,
    required this.text,
    required this.isSelected,
    required this.isCorrect,
    required this.revealAnswer,
    required this.onTap,
  });

  final String letter;
  final String text;
  final bool isSelected;
  final bool isCorrect;
  final bool revealAnswer;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    Color borderColor = colorScheme.outlineVariant;
    Color bgColor = colorScheme.surfaceContainerLowest;
    Color badgeColor = colorScheme.surfaceContainer;
    Color badgeTextColor = colorScheme.onSurface;
    IconData? trailingIcon;
    Color? trailingColor;

    if (revealAnswer) {
      if (isCorrect) {
        borderColor = colorScheme.secondary;
        bgColor = colorScheme.secondaryContainer.withValues(alpha: 0.60);
        badgeColor = colorScheme.secondary;
        badgeTextColor = colorScheme.onSecondary;
        trailingIcon = AppIcons.checkCircle;
        trailingColor = colorScheme.secondary;
      } else if (isSelected) {
        borderColor = colorScheme.error;
        bgColor = colorScheme.errorContainer.withValues(alpha: 0.65);
        badgeColor = colorScheme.error;
        badgeTextColor = colorScheme.onError;
        trailingIcon = AppIcons.close;
        trailingColor = colorScheme.error;
      }
    }

    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: borderColor,
              width: (revealAnswer && (isCorrect || isSelected)) ? 1.8 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: badgeColor,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  letter,
                  style: textTheme.labelLarge?.copyWith(color: badgeTextColor),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  text,
                  style: textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: 8),
                Icon(trailingIcon, color: trailingColor, size: 22),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({
    required this.number,
    required this.question,
    required this.selectedIndex,
  });

  final int number;
  final QuizQuestion question;
  final int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isCorrect = selectedIndex == question.correctIndex;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              isCorrect ? AppIcons.checkCircle : AppIcons.close,
              color: isCorrect ? colorScheme.secondary : colorScheme.error,
              size: 22,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Q$number. ${question.question}',
                    style: textTheme.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Correct: ${question.correctAnswer}',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.secondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (!isCorrect && selectedIndex != null)
                    Text(
                      'Your answer: ${question.options[selectedIndex!]}',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.error,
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
