import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/cleo_icons.dart';
import '../theme/cleo_tokens.dart';
import 'cleo_icon.dart';

/// The subtle repeating diagonal hairline texture from `.foil-card::before`
/// (`repeating-linear-gradient(115deg, transparent 0 18px, rgba(...,.05)
/// 18px 19px)`) — a CSS repeating-gradient has no direct Flutter
/// equivalent, so this draws the same 19px-spaced hairlines directly.
class _FoilPatternPainter extends CustomPainter {
  const _FoilPatternPainter({required this.color});

  final Color color;

  static const _spacing = 19.0;
  static const _angle = -25 * math.pi / 180;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    final diagonal = size.width + size.height;
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(_angle);
    canvas.translate(-diagonal / 2, -diagonal / 2);
    for (double x = 0; x <= diagonal; x += _spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, diagonal), paint);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _FoilPatternPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// The gold-foil membership card — the one reserved use of the foil
/// palette, matching `.foil-card`. This is the system's hero component;
/// see docs/design/storybook/screens/member-card.html.
///
/// The web version tilts toward the cursor on hover; here it tilts as the
/// user drags a finger across the card, then eases back to flat on release.
class CleoFoilCard extends StatefulWidget {
  final String brand;
  final String tier;
  final String name;
  final String id;
  final String points;

  const CleoFoilCard({
    super.key,
    this.brand = 'Cleo',
    required this.tier,
    required this.name,
    required this.id,
    required this.points,
  });

  @override
  State<CleoFoilCard> createState() => _CleoFoilCardState();
}

class _CleoFoilCardState extends State<CleoFoilCard>
    with SingleTickerProviderStateMixin {
  Offset _tilt = Offset.zero;
  late final AnimationController _shineController;

  static const _maxTiltRad = 10 * math.pi / 180;

  @override
  void initState() {
    super.initState();
    // Matches `.foil-card`'s `foil-drift` keyframes (7s, ease-in-out,
    // infinite) — its 0%/100% keyframes are identical, so a single
    // (non-reversing) repeating loop already produces the same smooth
    // there-and-back drift.
    _shineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 7000),
    )..repeat();
  }

  @override
  void dispose() {
    _shineController.dispose();
    super.dispose();
  }

  void _updateTilt(Offset localPosition, Size size) {
    final px = (localPosition.dx / size.width) - 0.5;
    final py = (localPosition.dy / size.height) - 0.5;
    setState(() => _tilt = Offset(px * _maxTiltRad, -py * _maxTiltRad));
  }

  void _resetTilt() => setState(() => _tilt = Offset.zero);

  @override
  Widget build(BuildContext context) {
    final tokens =
        Theme.of(context).extension<CleoTokens>() ?? CleoTokens.light();
    final textTheme = Theme.of(context).textTheme;
    final goldSoft = tokens.foilGold100.withValues(alpha: 0.65);

    return AspectRatio(
      aspectRatio: 1.586,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = constraints.biggest;
          return GestureDetector(
            onPanUpdate: (d) => _updateTilt(d.localPosition, size),
            onPanEnd: (_) => _resetTilt(),
            onPanCancel: _resetTilt,
            child: TweenAnimationBuilder<Offset>(
              tween: Tween(begin: _tilt, end: _tilt),
              duration: tokens.durBase,
              curve: tokens.easeOut,
              builder: (context, tilt, child) {
                final matrix = Matrix4.identity()
                  ..setEntry(3, 2, 0.0012)
                  ..rotateX(tilt.dy)
                  ..rotateY(tilt.dx);
                return Transform(
                  alignment: Alignment.center,
                  transform: matrix,
                  child: child,
                );
              },
              // Kept outside the ClipRRect below — a BoxShadow painted on a
              // clipped child is trimmed to the clip bounds and never shows.
              // Static, matching `.foil-card`'s box-shadow: var(--shadow-
              // foil) — the CSS has no shadow animation, only the shine
              // layer inside moves.
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: tokens.shadowFoil,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: tokens.foilBlack),
                    child: Stack(
                      children: [
                        // Soft radial glow, top-left — matches
                        // `.foil-card::before`'s radial-gradient layer.
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: RadialGradient(
                                center: const Alignment(-0.6, -0.6),
                                radius: 0.9,
                                colors: [
                                  tokens.foilGold100.withValues(alpha: 0.16),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        ),
                        // Repeating diagonal hairline texture — matches
                        // `.foil-card::before`'s repeating-linear-gradient
                        // layer (a CSS repeating-gradient has no Flutter
                        // gradient equivalent, so this is hand-painted).
                        Positioned.fill(
                          child: CustomPaint(
                            painter: _FoilPatternPainter(
                              color: tokens.foilGold300.withValues(alpha: 0.05),
                            ),
                          ),
                        ),
                        // Animated foil-shine drift — matches `.foil-shine`
                        // (inset -40%, the full foil gradient at 16%
                        // opacity, drifting via translate+rotate).
                        AnimatedBuilder(
                          animation: _shineController,
                          builder: (context, _) {
                            final t = _shineController.value;
                            // Triangle wave 0→1→0 over one cycle, matching
                            // foil-drift's 0%→50%→100% (same start/end
                            // state) keyframe shape.
                            final progress = Curves.easeInOut.transform(
                              t <= 0.5 ? t * 2 : (1 - t) * 2,
                            );
                            final dx = (-0.06 + 0.12 * progress) * size.width;
                            final dy = (-0.04 + 0.08 * progress) * size.height;
                            final rotation = 3 * progress * math.pi / 180;
                            return Positioned(
                              left: -size.width * 0.4 + dx,
                              top: -size.height * 0.4 + dy,
                              width: size.width * 1.8,
                              height: size.height * 1.8,
                              child: Transform.rotate(
                                angle: rotation,
                                child: Opacity(
                                  opacity: 0.16,
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      gradient: tokens.foilGradient,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ShaderMask(
                                    shaderCallback: (bounds) => tokens
                                        .foilGradient
                                        .createShader(bounds),
                                    child: Text(
                                      widget.brand,
                                      style: textTheme.headlineLarge?.copyWith(
                                        color: Colors.white,
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: tokens.foilGold300.withValues(
                                          alpha: 0.4,
                                        ),
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        tokens.radiusPill,
                                      ),
                                    ),
                                    child: Text(
                                      widget.tier.toUpperCase(),
                                      style: textTheme.bodySmall?.copyWith(
                                        color: tokens.foilGold300,
                                        letterSpacing: 1.2,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                              Text(
                                widget.name,
                                style: textTheme.displaySmall?.copyWith(
                                  color: Colors.white,
                                  fontSize: 26,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                widget.id,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: goldSoft,
                                  letterSpacing: 2,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                              const Spacer(),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'POIN',
                                        style: textTheme.bodySmall?.copyWith(
                                          color: tokens.foilGold100.withValues(
                                            alpha: 0.6,
                                          ),
                                          letterSpacing: 0.8,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        widget.points,
                                        style: textTheme.headlineLarge
                                            ?.copyWith(color: Colors.white),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    width: 40,
                                    height: 40,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      gradient: tokens.foilGradient,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: ExcludeSemantics(
                                      child: CleoIcon(
                                        CleoIcons.sparkle,
                                        size: 20,
                                        color: tokens.foilBlack,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
