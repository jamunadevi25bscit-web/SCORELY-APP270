import 'package:material_ui/material_ui.dart';

import '../../data/models/traditional_game_model.dart';
import '../theme/app_icons.dart';

/// Displays a real editorial photograph for a traditional Indian game with a
/// graceful icon-badge fallback if the asset cannot be loaded.
class GamePhoto extends StatelessWidget {
  const GamePhoto({
    super.key,
    required this.game,
    this.width,
    this.height,
    this.borderRadius,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.fallbackIconSize = 26,
  });

  final TraditionalGame game;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final BoxFit fit;
  final AlignmentGeometry alignment;
  final double fallbackIconSize;

  @override
  Widget build(BuildContext context) {
    final accent = Color(game.accentHex);

    final image = Image.asset(
      game.imageAsset,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                accent.withValues(alpha: 0.22),
                accent.withValues(alpha: 0.08),
              ],
            ),
          ),
          child: Center(
            child: Icon(
              AppIcons.forGameCategory(game.category),
              color: accent,
              size: fallbackIconSize,
            ),
          ),
        );
      },
    );

    if (borderRadius != null) {
      return ClipRRect(
        borderRadius: borderRadius!,
        child: image,
      );
    }
    return image;
  }
}
