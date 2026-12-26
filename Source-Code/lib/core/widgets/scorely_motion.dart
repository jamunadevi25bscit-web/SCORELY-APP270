import 'package:material_ui/material_ui.dart';

/// Smooth fade-and-rise entrance animation using [TweenAnimationBuilder]
/// (no manual [AnimationController] lifecycle required).
class StaggeredEntrance extends StatelessWidget {
  const StaggeredEntrance({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 360),
    this.offsetY = 14,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final double offsetY;

  @override
  Widget build(BuildContext context) {
    final totalMs = delay.inMilliseconds + duration.inMilliseconds;
    final beginFraction =
        totalMs > 0 ? delay.inMilliseconds / totalMs : 0.0;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: totalMs == 0 ? 1 : totalMs),
      curve: Interval(beginFraction, 1.0, curve: Curves.easeOutCubic),
      builder: (context, value, widgetChild) {
        return Opacity(
          opacity: value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, (1 - value) * offsetY),
            child: widgetChild,
          ),
        );
      },
      child: child,
    );
  }
}

/// Decorative kolam-inspired concentric corner arcs for hero banners,
/// giving SCORELY screens a unified Indian heritage texture.
class HeritageBannerPattern extends StatelessWidget {
  const HeritageBannerPattern({
    super.key,
    required this.child,
    required this.accentColor,
    required this.secondaryColor,
    this.borderRadius = 22,
  });

  final Widget child;
  final Color accentColor;
  final Color secondaryColor;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: CustomPaint(
        painter: _KolamCornerPainter(
          accentColor: accentColor,
          secondaryColor: secondaryColor,
        ),
        child: child,
      ),
    );
  }
}

class _KolamCornerPainter extends CustomPainter {
  const _KolamCornerPainter({
    required this.accentColor,
    required this.secondaryColor,
  });

  final Color accentColor;
  final Color secondaryColor;

  @override
  void paint(Canvas canvas, Size size) {
    final ringPaint = Paint()
      ..color = accentColor.withValues(alpha: 0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    final secondaryPaint = Paint()
      ..color = secondaryColor.withValues(alpha: 0.10)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final topRight = Offset(size.width * 0.96, size.height * 0.08);
    for (var i = 1; i <= 3; i++) {
      canvas.drawCircle(topRight, 26.0 * i, ringPaint);
    }

    final bottomLeft = Offset(size.width * 0.04, size.height * 0.96);
    for (var i = 1; i <= 2; i++) {
      canvas.drawCircle(bottomLeft, 24.0 * i, secondaryPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _KolamCornerPainter oldDelegate) {
    return oldDelegate.accentColor != accentColor ||
        oldDelegate.secondaryColor != secondaryColor;
  }
}
