import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';

/// Frosted glassmorphism container with backdrop blur and 1px hairline border .
class GlassContainer extends StatelessWidget {
  const GlassContainer({
    required this.child,
    this.padding,
    this.borderRadius = AppSpacing.radiusMd,
    this.blurSigma = 14.0,
    this.backgroundColor,
    this.borderColor,
    this.boxShadow,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final double blurSigma;
  final Color? backgroundColor;
  final Color? borderColor;
  final List<BoxShadow>? boxShadow;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    final radius = BorderRadius.circular(borderRadius);

    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: AnimatedContainer(
          duration: AppSpacing.stateChangeDuration,
          curve: Curves.easeOut,
          padding: padding,
          decoration: BoxDecoration(
            color: backgroundColor ?? tokens.glassSurface,
            borderRadius: radius,
            border: Border.all(color: borderColor ?? tokens.glassBorder),
            boxShadow: boxShadow,
          ),
          child: child,
        ),
      ),
    );
  }
}
