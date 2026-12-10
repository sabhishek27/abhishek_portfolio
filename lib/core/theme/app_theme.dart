import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

/// Custom theme extension holding exact Cobalt Blueprint glassmorphism tokens
/// for smooth animated light/dark theme transitions.
@immutable
class PortfolioThemeExtension extends ThemeExtension<PortfolioThemeExtension> {
  const PortfolioThemeExtension({
    required this.scaffoldBackground,
    required this.headerBackground,
    required this.primaryText,
    required this.secondaryText,
    required this.mutedText,
    required this.accentPrimary,
    required this.accentSecondary,
    required this.glassSurface,
    required this.glassSurfaceElevated,
    required this.glassBorder,
    required this.glassBorderHighlight,
    required this.inputFill,
    required this.primaryButtonBg,
    required this.primaryButtonText,
    required this.primaryButtonBorder,
    required this.secondaryButtonBg,
    required this.secondaryButtonText,
    required this.accordionOpenBg,
    required this.accordionOpenBorder,
    required this.chipFill,
    required this.glowTopRight,
    required this.glowMiddleLeft,
    required this.glowBottomRight,
    required this.progressTrack,
    required this.green,
  });

  final Color scaffoldBackground;
  final Color headerBackground;
  final Color primaryText;
  final Color secondaryText;
  final Color mutedText;
  final Color accentPrimary;
  final Color accentSecondary;
  final Color glassSurface;
  final Color glassSurfaceElevated;
  final Color glassBorder;
  final Color glassBorderHighlight;
  final Color inputFill;
  final Color primaryButtonBg;
  final Color primaryButtonText;
  final Color primaryButtonBorder;
  final Color secondaryButtonBg;
  final Color secondaryButtonText;
  final Color accordionOpenBg;
  final Color accordionOpenBorder;
  final Color chipFill;
  final Color glowTopRight;
  final Color glowMiddleLeft;
  final Color glowBottomRight;
  final Color progressTrack;
  final Color green;

  static const PortfolioThemeExtension dark = PortfolioThemeExtension(
    scaffoldBackground: AppColors.lightInverseSurface,
    headerBackground: Color(0xBF2E3039),
    primaryText: AppColors.lightInverseOnSurface,
    secondaryText: AppColors.darkOnSurfaceVariant,
    mutedText: Color(0xCCEEF0FA),
    accentPrimary: AppColors.lightInversePrimary,
    accentSecondary: AppColors.darkSecondary,
    glassSurface: Color(0x991E1F27),
    glassSurfaceElevated: Color(0xE61E1F27),
    glassBorder: Color(0x26F0F0FB),
    glassBorderHighlight: Color(0x80B7C4FF),
    inputFill: Color(0x991A1B23),
    primaryButtonBg: Color(0x991D4ED8),
    primaryButtonText: AppColors.lightOnPrimary,
    primaryButtonBorder: Color(0x80B7C4FF),
    secondaryButtonBg: Color(0x1AF0F0FB),
    secondaryButtonText: AppColors.lightInverseOnSurface,
    accordionOpenBg: Color(0x331D4ED8),
    accordionOpenBorder: Color(0x99B7C4FF),
    chipFill: Color(0x1AF0F0FB),
    glowTopRight: Color(0x4D1D4ED8),
    glowMiddleLeft: Color(0x26FFB3B6),
    glowBottomRight: Color(0x33B7C4FF),
    progressTrack: Color(0x26F0F0FB),
    green: Color(0xFF008000),
  );

  static const PortfolioThemeExtension light = PortfolioThemeExtension(
    scaffoldBackground: AppColors.darkInverseSurface,
    headerBackground: Color(0xBFE2E1ED),
    primaryText: AppColors.darkInverseOnSurface,
    secondaryText: AppColors.lightOnSurfaceVariant,
    mutedText: Color(0xCC2E3039),
    accentPrimary: AppColors.lightPrimary,
    accentSecondary: AppColors.lightSecondary,
    glassSurface: Color(0xB3FFFFFF),
    glassSurfaceElevated: Color(0xF2FFFFFF),
    glassBorder: Color(0x262E3039),
    glassBorderHighlight: Color(0x992151DA),
    inputFill: Color(0xCCFFFFFF),
    primaryButtonBg: Color(0xE62151DA),
    primaryButtonText: AppColors.lightOnPrimary,
    primaryButtonBorder: Color(0x40FFFFFF),
    secondaryButtonBg: Color(0xA6FFFFFF),
    secondaryButtonText: AppColors.lightOnSurface,
    accordionOpenBg: Color(0x262151DA),
    accordionOpenBorder: Color(0x992151DA),
    chipFill: Color(0xBFEDEDF9),
    glowTopRight: Color(0x332151DA),
    glowMiddleLeft: Color(0x26BA0035),
    glowBottomRight: Color(0x262151DA),
    progressTrack: Color(0x262E3039),
    green: Color(0xFF008000),
  );

  @override
  PortfolioThemeExtension copyWith({
    Color? scaffoldBackground,
    Color? headerBackground,
    Color? primaryText,
    Color? secondaryText,
    Color? mutedText,
    Color? accentPrimary,
    Color? accentSecondary,
    Color? glassSurface,
    Color? glassSurfaceElevated,
    Color? glassBorder,
    Color? glassBorderHighlight,
    Color? inputFill,
    Color? primaryButtonBg,
    Color? primaryButtonText,
    Color? primaryButtonBorder,
    Color? secondaryButtonBg,
    Color? secondaryButtonText,
    Color? accordionOpenBg,
    Color? accordionOpenBorder,
    Color? chipFill,
    Color? glowTopRight,
    Color? glowMiddleLeft,
    Color? glowBottomRight,
    Color? progressTrack,
    Color? green,
  }) {
    return PortfolioThemeExtension(
      scaffoldBackground: scaffoldBackground ?? this.scaffoldBackground,
      headerBackground: headerBackground ?? this.headerBackground,
      primaryText: primaryText ?? this.primaryText,
      secondaryText: secondaryText ?? this.secondaryText,
      mutedText: mutedText ?? this.mutedText,
      accentPrimary: accentPrimary ?? this.accentPrimary,
      accentSecondary: green ?? this.accentSecondary,
      glassSurface: glassSurface ?? this.glassSurface,
      glassSurfaceElevated: glassSurfaceElevated ?? this.glassSurfaceElevated,
      glassBorder: glassBorder ?? this.glassBorder,
      glassBorderHighlight: glassBorderHighlight ?? this.glassBorderHighlight,
      inputFill: inputFill ?? this.inputFill,
      primaryButtonBg: primaryButtonBg ?? this.primaryButtonBg,
      primaryButtonText: primaryButtonText ?? this.primaryButtonText,
      primaryButtonBorder: primaryButtonBorder ?? this.primaryButtonBorder,
      secondaryButtonBg: secondaryButtonBg ?? this.secondaryButtonBg,
      secondaryButtonText: secondaryButtonText ?? this.secondaryButtonText,
      accordionOpenBg: accordionOpenBg ?? this.accordionOpenBg,
      accordionOpenBorder: accordionOpenBorder ?? this.accordionOpenBorder,
      chipFill: chipFill ?? this.chipFill,
      glowTopRight: glowTopRight ?? this.glowTopRight,
      glowMiddleLeft: glowMiddleLeft ?? this.glowMiddleLeft,
      glowBottomRight: glowBottomRight ?? this.glowBottomRight,
      progressTrack: progressTrack ?? this.progressTrack,
      green: green ?? this.green,
    );
  }

  @override
  PortfolioThemeExtension lerp(
    covariant ThemeExtension<PortfolioThemeExtension>? other,
    double t,
  ) {
    if (other is! PortfolioThemeExtension) {
      return this;
    }
    return PortfolioThemeExtension(
      scaffoldBackground:
          Color.lerp(scaffoldBackground, other.scaffoldBackground, t)!,
      headerBackground:
          Color.lerp(headerBackground, other.headerBackground, t)!,
      primaryText: Color.lerp(primaryText, other.primaryText, t)!,
      secondaryText: Color.lerp(secondaryText, other.secondaryText, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
      accentPrimary: Color.lerp(accentPrimary, other.accentPrimary, t)!,
      accentSecondary: Color.lerp(accentSecondary, other.accentSecondary, t)!,
      glassSurface: Color.lerp(glassSurface, other.glassSurface, t)!,
      glassSurfaceElevated:
          Color.lerp(glassSurfaceElevated, other.glassSurfaceElevated, t)!,
      glassBorder: Color.lerp(glassBorder, other.glassBorder, t)!,
      glassBorderHighlight:
          Color.lerp(glassBorderHighlight, other.glassBorderHighlight, t)!,
      inputFill: Color.lerp(inputFill, other.inputFill, t)!,
      primaryButtonBg: Color.lerp(primaryButtonBg, other.primaryButtonBg, t)!,
      primaryButtonText:
          Color.lerp(primaryButtonText, other.primaryButtonText, t)!,
      primaryButtonBorder:
          Color.lerp(primaryButtonBorder, other.primaryButtonBorder, t)!,
      secondaryButtonBg:
          Color.lerp(secondaryButtonBg, other.secondaryButtonBg, t)!,
      secondaryButtonText:
          Color.lerp(secondaryButtonText, other.secondaryButtonText, t)!,
      accordionOpenBg: Color.lerp(accordionOpenBg, other.accordionOpenBg, t)!,
      accordionOpenBorder:
          Color.lerp(accordionOpenBorder, other.accordionOpenBorder, t)!,
      chipFill: Color.lerp(chipFill, other.chipFill, t)!,
      glowTopRight: Color.lerp(glowTopRight, other.glowTopRight, t)!,
      glowMiddleLeft: Color.lerp(glowMiddleLeft, other.glowMiddleLeft, t)!,
      glowBottomRight: Color.lerp(glowBottomRight, other.glowBottomRight, t)!,
      progressTrack: Color.lerp(progressTrack, other.progressTrack, t)!,
      green: Color.lerp(green, other.green, t)!,
    );
  }
}

/// Provides Material [ThemeData] for both Dark and Light Cobalt Blueprint themes.
abstract final class AppTheme {
  static ThemeData get darkTheme {
    const tokens = PortfolioThemeExtension.dark;
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: tokens.scaffoldBackground,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.darkPrimary,
        onPrimary: AppColors.darkOnPrimary,
        primaryContainer: AppColors.darkPrimaryContainer,
        onPrimaryContainer: AppColors.darkOnPrimaryContainer,
        secondary: AppColors.darkSecondary,
        onSecondary: AppColors.darkOnSecondary,
        secondaryContainer: AppColors.darkSecondaryContainer,
        onSecondaryContainer: AppColors.darkOnSecondaryContainer,
        tertiary: AppColors.darkTertiary,
        onTertiary: AppColors.darkOnTertiary,
        error: AppColors.darkError,
        onError: AppColors.darkOnError,
        surface: AppColors.darkSurface,
        onSurface: AppColors.darkOnSurface,
        onSurfaceVariant: AppColors.darkOnSurfaceVariant,
        outline: AppColors.darkOutline,
        outlineVariant: AppColors.darkOutlineVariant,
      ),
      textTheme: AppTypography.buildTextTheme(
        onSurface: tokens.primaryText,
        onSurfaceVariant: tokens.secondaryText,
      ),
      dividerColor: tokens.glassBorder,
      inputDecorationTheme: _inputDecorationTheme(tokens),
      extensions: const [tokens],
    );
  }

  static ThemeData get lightTheme {
    const tokens = PortfolioThemeExtension.light;
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: tokens.scaffoldBackground,
      colorScheme: const ColorScheme.light(
        primary: AppColors.lightPrimary,
        onPrimary: AppColors.lightOnPrimary,
        primaryContainer: AppColors.lightPrimaryContainer,
        onPrimaryContainer: AppColors.lightOnPrimaryContainer,
        secondary: AppColors.lightSecondary,
        onSecondary: AppColors.lightOnSecondary,
        secondaryContainer: AppColors.lightSecondaryContainer,
        onSecondaryContainer: AppColors.lightOnSecondaryContainer,
        tertiary: AppColors.lightTertiary,
        onTertiary: AppColors.lightOnTertiary,
        error: AppColors.lightError,
        onError: AppColors.lightOnError,
        surface: AppColors.lightSurface,
        onSurface: AppColors.lightOnSurface,
        onSurfaceVariant: AppColors.lightOnSurfaceVariant,
        outline: AppColors.lightOutline,
        outlineVariant: AppColors.lightOutlineVariant,
      ),
      textTheme: AppTypography.buildTextTheme(
        onSurface: tokens.primaryText,
        onSurfaceVariant: tokens.secondaryText,
      ),
      dividerColor: tokens.glassBorder,
      inputDecorationTheme: _inputDecorationTheme(tokens),
      extensions: const [tokens],
    );
  }

  static InputDecorationTheme _inputDecorationTheme(
    PortfolioThemeExtension tokens,
  ) {
    final baseBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
      borderSide: BorderSide(color: tokens.glassBorder),
    );
    return InputDecorationTheme(
      filled: true,
      fillColor: tokens.inputFill,
      hintStyle: AppTypography.bodyMd(color: tokens.secondaryText),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      border: baseBorder,
      enabledBorder: baseBorder,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
        borderSide: BorderSide(color: tokens.accentPrimary, width: 1.4),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
        borderSide: const BorderSide(color: AppColors.lightError),
      ),
    );
  }
}

extension PortfolioThemeContext on BuildContext {
  PortfolioThemeExtension get portfolioTheme =>
      Theme.of(this).extension<PortfolioThemeExtension>() ??
      PortfolioThemeExtension.dark;
}
