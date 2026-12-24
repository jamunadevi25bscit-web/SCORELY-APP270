import 'dart:async';
import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/scorely_logo.dart';

/// Animated launch splash screen showcasing SCORELY's heritage logo,
/// brand wordmark, and "Discover. Play. Preserve." tagline.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.duration = const Duration(milliseconds: 2600),
  });

  /// Delay before automatically navigating to the dashboard.
  final Duration duration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<double> _titleFade;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _taglineFade;
  late final Animation<double> _footerFade;
  Timer? _navTimer;
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    _logoScale = Tween<double>(begin: 0.72, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.55, curve: Curves.easeOutBack),
      ),
    );

    _logoFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.40, curve: Curves.easeOut),
    );

    _titleFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.28, 0.68, curve: Curves.easeOut),
    );

    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.28, 0.68, curve: Curves.easeOutCubic),
      ),
    );

    _taglineFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.50, 0.88, curve: Curves.easeOut),
    );

    _footerFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.68, 1.0, curve: Curves.easeIn),
    );

    _controller.forward();
    _navTimer = Timer(widget.duration, _goToDashboard);
  }

  void _goToDashboard() {
    if (_hasNavigated || !mounted) return;
    _hasNavigated = true;
    _navTimer?.cancel();
    context.go(AppRoutes.dashboard);
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final tokens = context.scorelyColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bgGradient = isDark
        ? const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.brownNightLowest,
              AppColors.brownNight,
              Color(0xFF281911),
            ],
          )
        : const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFFCF4),
              AppColors.cream,
              Color(0xFFF3E2C4),
            ],
          );

    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _goToDashboard,
        child: DecoratedBox(
          decoration: BoxDecoration(gradient: bgGradient),
          child: Stack(
            fit: StackFit.expand,
            children: [
              CustomPaint(
                painter: _HeritageKolamPainter(
                  orangeColor: tokens.orangeAccent.withValues(
                    alpha: isDark ? 0.14 : 0.12,
                  ),
                  greenColor: tokens.greenAccent.withValues(
                    alpha: isDark ? 0.14 : 0.11,
                  ),
                  brownColor: colorScheme.outline.withValues(
                    alpha: isDark ? 0.18 : 0.14,
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 28,
                  ),
                  child: Column(
                    children: [
                      const Spacer(flex: 3),
                      FadeTransition(
                        opacity: _logoFade,
                        child: ScaleTransition(
                          scale: _logoScale,
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  tokens.orangeAccent.withValues(
                                    alpha: isDark ? 0.22 : 0.14,
                                  ),
                                  tokens.greenAccent.withValues(
                                    alpha: isDark ? 0.08 : 0.05,
                                  ),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                            child: const ScorelyLogo(
                              size: 168,
                              useCardBackground: false,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      FadeTransition(
                        opacity: _titleFade,
                        child: SlideTransition(
                          position: _titleSlide,
                          child: Text(
                            AppConstants.appName,
                            style: textTheme.displaySmall?.copyWith(
                              color: isDark
                                  ? AppColors.brownTextLight
                                  : AppColors.brownEspresso,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 6.0,
                              fontSize: 38,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      FadeTransition(
                        opacity: _taglineFade,
                        child: Column(
                          children: [
                            _OrnamentalDivider(
                              orangeColor: tokens.orangeAccent,
                              greenColor: tokens.greenAccent,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              AppConstants.appTagline,
                              textAlign: TextAlign.center,
                              style: textTheme.titleMedium?.copyWith(
                                color: tokens.greenAccent,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.4,
                                fontSize: 17,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              AppConstants.appSubtitle,
                              textAlign: TextAlign.center,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                letterSpacing: 0.6,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(flex: 3),
                      FadeTransition(
                        opacity: _footerFade,
                        child: Column(
                          children: [
                            SizedBox(
                              width: 112,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: LinearProgressIndicator(
                                  minHeight: 3.5,
                                  color: tokens.orangeAccent,
                                  backgroundColor:
                                      colorScheme.outlineVariant.withValues(
                                    alpha: 0.65,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              'Tap anywhere to continue',
                              style: textTheme.labelSmall?.copyWith(
                                color: colorScheme.onSurfaceVariant.withValues(
                                  alpha: 0.8,
                                ),
                                letterSpacing: 0.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Decorative diamond & hairline divider echoing traditional Indian motifs.
class _OrnamentalDivider extends StatelessWidget {
  const _OrnamentalDivider({
    required this.orangeColor,
    required this.greenColor,
  });

  final Color orangeColor;
  final Color greenColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 44,
          height: 1.5,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [orangeColor.withValues(alpha: 0), orangeColor],
            ),
          ),
        ),
        const SizedBox(width: 8),
        Transform.rotate(
          angle: math.pi / 4,
          child: Container(
            width: 7,
            height: 7,
            color: greenColor,
          ),
        ),
        const SizedBox(width: 6),
        Container(
          width: 5,
          height: 5,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: orangeColor,
          ),
        ),
        const SizedBox(width: 6),
        Transform.rotate(
          angle: math.pi / 4,
          child: Container(
            width: 7,
            height: 7,
            color: greenColor,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          width: 44,
          height: 1.5,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [orangeColor, orangeColor.withValues(alpha: 0)],
            ),
          ),
        ),
      ],
    );
  }
}

/// Subtle kolam-inspired geometric background arcs along the top and bottom edges.
class _HeritageKolamPainter extends CustomPainter {
  const _HeritageKolamPainter({
    required this.orangeColor,
    required this.greenColor,
    required this.brownColor,
  });

  final Color orangeColor;
  final Color greenColor;
  final Color brownColor;

  @override
  void paint(Canvas canvas, Size size) {
    final orangeStroke = Paint()
      ..color = orangeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    final greenStroke = Paint()
      ..color = greenColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    final brownStroke = Paint()
      ..color = brownColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final dotPaint = Paint()
      ..color = orangeColor
      ..style = PaintingStyle.fill;

    // Top-right kolam concentric arc motif
    final topRight = Offset(size.width * 0.96, size.height * 0.04);
    for (var i = 1; i <= 4; i++) {
      final radius = 48.0 * i;
      canvas.drawCircle(
        topRight,
        radius,
        i.isEven ? orangeStroke : brownStroke,
      );
    }

    // Bottom-left kolam concentric arc motif
    final bottomLeft = Offset(size.width * 0.04, size.height * 0.96);
    for (var i = 1; i <= 4; i++) {
      final radius = 48.0 * i;
      canvas.drawCircle(
        bottomLeft,
        radius,
        i.isEven ? greenStroke : brownStroke,
      );
    }

    // Delicate 8-petal halo behind the center logo area
    final center = Offset(size.width * 0.5, size.height * 0.42);
    final haloRadius = math.min(size.width, size.height) * 0.36;
    canvas.drawCircle(center, haloRadius, brownStroke);

    for (var i = 0; i < 8; i++) {
      final angle = (i * math.pi) / 4;
      final dotCenter = Offset(
        center.dx + math.cos(angle) * haloRadius,
        center.dy + math.sin(angle) * haloRadius,
      );
      canvas.drawCircle(dotCenter, 3.2, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _HeritageKolamPainter oldDelegate) {
    return oldDelegate.orangeColor != orangeColor ||
        oldDelegate.greenColor != greenColor ||
        oldDelegate.brownColor != brownColor;
  }
}
