import 'package:material_ui/material_ui.dart';

import '../constants/app_constants.dart';

/// Displays SCORELY's Indian heritage lotus & Pachisi emblem.
///
/// Set [useCardBackground] to `false` to render the transparent circular mark.
/// Set [showWordmark] to `true` to display the `SCORELY` title alongside the mark.
class ScorelyLogo extends StatelessWidget {
  const ScorelyLogo({
    super.key,
    this.size = 48,
    this.useCardBackground = false,
    this.showWordmark = false,
    this.showTagline = false,
    this.wordmarkColor,
  });

  final double size;
  final bool useCardBackground;
  final bool showWordmark;
  final bool showTagline;
  final Color? wordmarkColor;

  @override
  Widget build(BuildContext context) {
    final asset =
        useCardBackground ? AppConstants.logoAsset : AppConstants.logoMarkAsset;

    final image = Image.asset(
      asset,
      width: size,
      height: size,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
      semanticLabel: '${AppConstants.appName} logo',
    );

    if (!showWordmark) {
      return image;
    }

    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final resolvedColor = wordmarkColor ?? colorScheme.onSurface;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        image,
        SizedBox(width: size * 0.28),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppConstants.appName,
              style: textTheme.titleLarge?.copyWith(
                color: resolvedColor,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
            if (showTagline)
              Text(
                AppConstants.appTagline,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
      ],
    );
  }
}
