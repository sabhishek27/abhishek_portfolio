import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';

/// Fixed ambient radial glow background layer matching the Stitch glassmorphism canvas.
class AmbientGlowBackground extends StatelessWidget {
  const AmbientGlowBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    return AnimatedContainer(
      duration: AppSpacing.themeSwitchDuration,
      curve: Curves.easeInOut,
      color: tokens.scaffoldBackground,
      child: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 840;
                  final topOrb = isWide ? 384.0 : 256.0;
                  final midOrb = isWide ? 320.0 : 240.0;
                  final bottomOrb = isWide ? 384.0 : 288.0;
                  return Stack(
                    children: [
                      Positioned(
                        top: isWide ? -96 : -64,
                        right: isWide ? -96 : -64,
                        child: _GlowOrb(
                          size: topOrb,
                          color: tokens.glowTopRight,
                        ),
                      ),
                      Positioned(
                        top: constraints.maxHeight * 0.32,
                        left: isWide ? -128 : -96,
                        child: _GlowOrb(
                          size: midOrb,
                          color: tokens.glowMiddleLeft,
                        ),
                      ),
                      Positioned(
                        bottom: -40,
                        right: constraints.maxWidth * 0.22,
                        child: _GlowOrb(
                          size: bottomOrb,
                          color: tokens.glowBottomRight,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppSpacing.themeSwitchDuration,
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color,
            color.withValues(alpha: color.a * 0.45),
            color.withValues(alpha: 0),
          ],
          stops: const [0.0, 0.48, 1.0],
        ),
      ),
    );
  }
}
