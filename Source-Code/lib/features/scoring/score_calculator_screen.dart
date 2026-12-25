import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_icons.dart';
import '../../core/widgets/app_drawer.dart';
import 'models/calculator_config.dart';

enum _Side { a, b }

class _ScoreLogEntry {
  const _ScoreLogEntry({
    required this.side,
    required this.actionId,
    required this.label,
    required this.points,
  });

  final _Side side;
  final String actionId;
  final String label;
  final int points;
}

/// Interactive score calculator for traditional Indian games with
/// clearly defined numeric scoring systems.
class ScoreCalculatorScreen extends StatefulWidget {
  const ScoreCalculatorScreen({super.key, this.initialGameId});

  /// Optional game ID to select when navigating from a game's scoring guide.
  final String? initialGameId;

  @override
  State<ScoreCalculatorScreen> createState() => _ScoreCalculatorScreenState();
}

class _ScoreCalculatorScreenState extends State<ScoreCalculatorScreen> {
  late CalculatorGameConfig _config;
  late String _nameA;
  late String _nameB;
  final Map<String, int> _countsA = <String, int>{};
  final Map<String, int> _countsB = <String, int>{};
  final List<_ScoreLogEntry> _history = <_ScoreLogEntry>[];
  _Side _activeSide = _Side.a;

  @override
  void initState() {
    super.initState();
    _config = ScoreCalculatorConfigs.byGameId(widget.initialGameId) ??
        ScoreCalculatorConfigs.all.first;
    _nameA = _config.sideALabel;
    _nameB = _config.sideBLabel;
  }

  int get _scoreA => _totalFor(_countsA);
  int get _scoreB => _totalFor(_countsB);

  int _totalFor(Map<String, int> counts) {
    var total = 0;
    for (final action in _config.actions) {
      total += (counts[action.id] ?? 0) * action.points;
    }
    return total;
  }

  void _selectGame(CalculatorGameConfig next) {
    if (next.gameId == _config.gameId) return;
    setState(() {
      _config = next;
      _nameA = next.sideALabel;
      _nameB = next.sideBLabel;
      _countsA.clear();
      _countsB.clear();
      _history.clear();
      _activeSide = _Side.a;
    });
  }

  void _addAction(CalculatorAction action) {
    setState(() {
      final target = _activeSide == _Side.a ? _countsA : _countsB;
      target[action.id] = (target[action.id] ?? 0) + 1;
      _history.add(
        _ScoreLogEntry(
          side: _activeSide,
          actionId: action.id,
          label: action.label,
          points: action.points,
        ),
      );
    });
  }

  void _adjustAction(CalculatorAction action, _Side side, int delta) {
    final target = side == _Side.a ? _countsA : _countsB;
    final current = target[action.id] ?? 0;
    final updated = current + delta;
    if (updated < 0) return;

    setState(() {
      if (updated == 0) {
        target.remove(action.id);
      } else {
        target[action.id] = updated;
      }
      if (delta > 0) {
        _history.add(
          _ScoreLogEntry(
            side: side,
            actionId: action.id,
            label: action.label,
            points: action.points,
          ),
        );
      } else {
        final removeIndex = _history.lastIndexWhere(
          (entry) => entry.side == side && entry.actionId == action.id,
        );
        if (removeIndex >= 0) {
          _history.removeAt(removeIndex);
        }
      }
    });
  }

  void _undoLast() {
    if (_history.isEmpty) return;
    setState(() {
      final last = _history.removeLast();
      final target = last.side == _Side.a ? _countsA : _countsB;
      final current = target[last.actionId] ?? 0;
      if (current <= 1) {
        target.remove(last.actionId);
      } else {
        target[last.actionId] = current - 1;
      }
    });
  }

  void _resetScores() {
    setState(() {
      _countsA.clear();
      _countsB.clear();
      _history.clear();
    });
  }

  Future<void> _renameSide(_Side side) async {
    final controller = TextEditingController(
      text: side == _Side.a ? _nameA : _nameB,
    );
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          side == _Side.a ? 'Rename First Side' : 'Rename Second Side',
        ),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: 'Player / Team Name'),
          onSubmitted: (value) => Navigator.of(dialogContext).pop(value),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(dialogContext).pop(controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (result != null && result.trim().isNotEmpty) {
      setState(() {
        if (side == _Side.a) {
          _nameA = result.trim();
        } else {
          _nameB = result.trim();
        }
      });
    }
  }

  String get _statusSummary {
    if (_scoreA == 0 && _scoreB == 0) {
      return 'Match ready — tap any scoring action below';
    }
    if (_scoreA == _scoreB) {
      return 'Scores tied at $_scoreA ${_config.unitLabel}';
    }
    final leader = _scoreA > _scoreB ? _nameA : _nameB;
    final diff = (_scoreA - _scoreB).abs();
    return '$leader leads by $diff ${_config.unitLabel}';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final accent = Color(_config.accentHex);

    return Scaffold(
      drawer: const AppDrawer(currentRoute: AppRoutes.scoreCalculator),
      appBar: AppBar(
        leading: widget.initialGameId != null
            ? IconButton(
                tooltip: 'Back',
                icon: const Icon(AppIcons.arrowBack),
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.go(AppRoutes.scoring);
                  }
                },
              )
            : Builder(
                builder: (drawerContext) => IconButton(
                  tooltip: 'Open navigation menu',
                  icon: const Icon(AppIcons.menu),
                  onPressed: () => Scaffold.of(drawerContext).openDrawer(),
                ),
              ),
        title: const Text('Score Calculator'),
        actions: [
          IconButton(
            tooltip: 'Undo last score',
            onPressed: _history.isNotEmpty ? _undoLast : null,
            icon: const Icon(AppIcons.undo),
          ),
          IconButton(
            tooltip: 'Reset scores',
            onPressed: (_scoreA > 0 || _scoreB > 0) ? _resetScores : null,
            icon: const Icon(AppIcons.refresh),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          // Game selector chips
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: ScoreCalculatorConfigs.all.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final config = ScoreCalculatorConfigs.all[index];
                final isSelected = config.gameId == _config.gameId;
                return ChoiceChip(
                  label: Text(config.gameName),
                  selected: isSelected,
                  onSelected: (_) => _selectGame(config),
                );
              },
            ),
          ),
          const SizedBox(height: 14),

          // Live scoreboard card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: accent.withValues(alpha: 0.35)),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  accent.withValues(alpha: 0.14),
                  colorScheme.surfaceContainerLow,
                ],
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(AppIcons.scoring, size: 18, color: accent),
                    const SizedBox(width: 6),
                    Text(
                      '${_config.gameName} Scoreboard',
                      style: textTheme.titleSmall?.copyWith(color: accent),
                    ),
                    const Spacer(),
                    Text(
                      _config.unitLabel.toUpperCase(),
                      style: textTheme.labelSmall?.copyWith(color: accent),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _ScoreSideTile(
                        name: _nameA,
                        score: _scoreA,
                        isActive: _activeSide == _Side.a,
                        isLeading: _scoreA > _scoreB,
                        accent: accent,
                        onSelect: () => setState(() => _activeSide = _Side.a),
                        onRename: () => _renameSide(_Side.a),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        'VS',
                        style: textTheme.labelMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    Expanded(
                      child: _ScoreSideTile(
                        name: _nameB,
                        score: _scoreB,
                        isActive: _activeSide == _Side.b,
                        isLeading: _scoreB > _scoreA,
                        accent: colorScheme.secondary,
                        onSelect: () => setState(() => _activeSide = _Side.b),
                        onRename: () => _renameSide(_Side.b),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.secondaryContainer
                        .withValues(alpha: 0.72),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        AppIcons.trophy,
                        size: 16,
                        color: colorScheme.secondary,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          _statusSummary,
                          style: textTheme.labelMedium?.copyWith(
                            color: colorScheme.onSecondaryContainer,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Active side indicator & quick hint
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Quick Add Points', style: textTheme.titleMedium),
                    if (_config.scoringHint != null)
                      Text(_config.scoringHint!, style: textTheme.bodySmall),
                  ],
                ),
              ),
              Chip(
                avatar: Icon(
                  AppIcons.checkCircle,
                  size: 16,
                  color: _activeSide == _Side.a
                      ? accent
                      : colorScheme.secondary,
                ),
                label: Text(_activeSide == _Side.a ? _nameA : _nameB),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Quick-tap scoring action buttons
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _config.actions
                .map(
                  (action) => FilledButton.tonalIcon(
                    onPressed: () => _addAction(action),
                    icon: const Icon(AppIcons.add, size: 17),
                    label: Text('${action.label} (+${action.points})'),
                  ),
                )
                .toList(growable: false),
          ),
          const SizedBox(height: 20),

          // Detailed per-action breakdown calculator
          Text('Point Breakdown', style: textTheme.titleMedium),
          const SizedBox(height: 8),
          for (var i = 0; i < _config.actions.length; i++) ...[
            if (i > 0) const SizedBox(height: 8),
            _BreakdownRow(
              action: _config.actions[i],
              nameA: _nameA,
              nameB: _nameB,
              countA: _countsA[_config.actions[i].id] ?? 0,
              countB: _countsB[_config.actions[i].id] ?? 0,
              accentA: accent,
              accentB: colorScheme.secondary,
              onDecrementA: () =>
                  _adjustAction(_config.actions[i], _Side.a, -1),
              onIncrementA: () =>
                  _adjustAction(_config.actions[i], _Side.a, 1),
              onDecrementB: () =>
                  _adjustAction(_config.actions[i], _Side.b, -1),
              onIncrementB: () =>
                  _adjustAction(_config.actions[i], _Side.b, 1),
            ),
          ],
          const SizedBox(height: 20),

          // Recent actions log
          if (_history.isNotEmpty) ...[
            Row(
              children: [
                Text('Recent Scoring Events', style: textTheme.titleMedium),
                const Spacer(),
                Text(
                  '${_history.length} logged',
                  style: textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: _history.reversed
                      .take(6)
                      .map(
                        (entry) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: entry.side == _Side.a
                                      ? accent
                                      : colorScheme.secondary,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  '${entry.side == _Side.a ? _nameA : _nameB} • ${entry.label}',
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                              ),
                              Text(
                                '+${entry.points}',
                                style: textTheme.labelMedium?.copyWith(
                                  color: entry.side == _Side.a
                                      ? accent
                                      : colorScheme.secondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(growable: false),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ScoreSideTile extends StatelessWidget {
  const _ScoreSideTile({
    required this.name,
    required this.score,
    required this.isActive,
    required this.isLeading,
    required this.accent,
    required this.onSelect,
    required this.onRename,
  });

  final String name;
  final int score;
  final bool isActive;
  final bool isLeading;
  final Color accent;
  final VoidCallback onSelect;
  final VoidCallback onRename;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: isActive
          ? colorScheme.surfaceContainerLowest
          : colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onSelect,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isActive ? accent : colorScheme.outlineVariant,
              width: isActive ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      name,
                      style: textTheme.titleSmall?.copyWith(
                        color: isActive ? accent : colorScheme.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 2),
                  InkWell(
                    onTap: onRename,
                    borderRadius: BorderRadius.circular(10),
                    child: Padding(
                      padding: const EdgeInsets.all(2),
                      child: Icon(
                        AppIcons.edit,
                        size: 13,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '$score',
                style: textTheme.displaySmall?.copyWith(
                  color: isLeading ? accent : colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                isActive ? 'Selected' : 'Tap to score',
                style: textTheme.labelSmall?.copyWith(
                  color: isActive ? accent : colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({
    required this.action,
    required this.nameA,
    required this.nameB,
    required this.countA,
    required this.countB,
    required this.accentA,
    required this.accentB,
    required this.onDecrementA,
    required this.onIncrementA,
    required this.onDecrementB,
    required this.onIncrementB,
  });

  final CalculatorAction action;
  final String nameA;
  final String nameB;
  final int countA;
  final int countB;
  final Color accentA;
  final Color accentB;
  final VoidCallback onDecrementA;
  final VoidCallback onIncrementA;
  final VoidCallback onDecrementB;
  final VoidCallback onIncrementB;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(action.label, style: textTheme.titleSmall),
                      Text(action.description, style: textTheme.bodySmall),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '+${action.points} each',
                    style: textTheme.labelSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _MiniStepper(
                    label: nameA,
                    count: countA,
                    points: countA * action.points,
                    color: accentA,
                    onDecrement: onDecrementA,
                    onIncrement: onIncrementA,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _MiniStepper(
                    label: nameB,
                    count: countB,
                    points: countB * action.points,
                    color: accentB,
                    onDecrement: onDecrementB,
                    onIncrement: onIncrementB,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniStepper extends StatelessWidget {
  const _MiniStepper({
    required this.label,
    required this.count,
    required this.points,
    required this.color,
    required this.onDecrement,
    required this.onIncrement,
  });

  final String label;
  final int count;
  final int points;
  final Color color;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: count > 0 ? onDecrement : null,
            icon: const Icon(AppIcons.remove, size: 16),
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
          ),
          Expanded(
            child: Column(
              children: [
                Text(
                  label,
                  style: textTheme.labelSmall?.copyWith(color: color),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '$count× (${points}p)',
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onIncrement,
            icon: const Icon(AppIcons.add, size: 16),
            color: color,
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
          ),
        ],
      ),
    );
  }
}
