import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../providers/app_providers.dart';
import '../theme/app_icons.dart';

/// Heart toggle button backed by [favouriteGamesProvider] local storage.
class FavouriteButton extends ConsumerWidget {
  const FavouriteButton({
    super.key,
    required this.gameId,
    required this.gameName,
    this.size = 22,
    this.activeColor,
    this.inactiveColor,
    this.compact = false,
  });

  final String gameId;
  final String gameName;
  final double size;
  final Color? activeColor;
  final Color? inactiveColor;
  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFav = ref.watch(
      favouriteGamesProvider.select((ids) => ids.contains(gameId)),
    );
    final colorScheme = Theme.of(context).colorScheme;
    final resolvedActive = activeColor ?? colorScheme.primary;
    final resolvedInactive = inactiveColor ?? colorScheme.onSurfaceVariant;

    return IconButton(
      tooltip: isFav ? 'Remove from favourites' : 'Add to favourites',
      visualDensity: compact ? VisualDensity.compact : VisualDensity.standard,
      padding: compact ? EdgeInsets.zero : const EdgeInsets.all(8),
      constraints: compact
          ? const BoxConstraints(minWidth: 32, minHeight: 32)
          : null,
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 180),
        transitionBuilder: (child, animation) =>
            ScaleTransition(scale: animation, child: child),
        child: Icon(
          isFav ? AppIcons.favourite : AppIcons.favouriteOutlined,
          key: ValueKey<bool>(isFav),
          size: size,
          color: isFav ? resolvedActive : resolvedInactive,
        ),
      ),
      onPressed: () async {
        final added =
            await ref.read(favouriteGamesProvider.notifier).toggle(gameId);
        if (!context.mounted) return;
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              duration: const Duration(seconds: 2),
              content: Text(
                added
                    ? 'Added $gameName to favourites'
                    : 'Removed $gameName from favourites',
              ),
            ),
          );
      },
    );
  }
}
