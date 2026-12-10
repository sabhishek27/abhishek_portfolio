import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Exact typographic scale using Wix Madefor Display, Radio Canada Big,
/// and Source Code Pro from the Stitch design tokens.
abstract final class AppTypography {
  static TextStyle displayLg({Color? color}) => GoogleFonts.wixMadeforDisplay(
        fontSize: 56,
        height: 62 / 56,
        letterSpacing: -1.2,
        fontWeight: FontWeight.w700,
        color: color,
      );

  static TextStyle displayLgMobile({Color? color}) =>
      GoogleFonts.wixMadeforDisplay(
        fontSize: 32,
        height: 38 / 32,
        letterSpacing: -0.6,
        fontWeight: FontWeight.w700,
        color: color,
      );

  static TextStyle headlineLg({Color? color}) => GoogleFonts.wixMadeforDisplay(
        fontSize: 36,
        height: 44 / 36,
        letterSpacing: -0.6,
        fontWeight: FontWeight.w700,
        color: color,
      );

  static TextStyle headlineLgMobile({Color? color}) =>
      GoogleFonts.wixMadeforDisplay(
        fontSize: 26,
        height: 32 / 26,
        letterSpacing: -0.4,
        fontWeight: FontWeight.w700,
        color: color,
      );

  static TextStyle headlineMd({Color? color}) => GoogleFonts.wixMadeforDisplay(
        fontSize: 24,
        height: 30 / 24,
        letterSpacing: -0.25,
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle headlineSm({Color? color}) => GoogleFonts.wixMadeforDisplay(
        fontSize: 20,
        height: 26 / 20,
        letterSpacing: -0.15,
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle bodyLg({Color? color}) => GoogleFonts.radioCanadaBig(
        fontSize: 18,
        height: 28 / 18,
        letterSpacing: 0,
        fontWeight: FontWeight.w400,
        color: color,
      );

  static TextStyle bodyMd({Color? color}) => GoogleFonts.radioCanadaBig(
        fontSize: 15,
        height: 24 / 15,
        letterSpacing: 0,
        fontWeight: FontWeight.w400,
        color: color,
      );

  static TextStyle bodySm({Color? color}) => GoogleFonts.radioCanadaBig(
        fontSize: 13,
        height: 20 / 13,
        letterSpacing: 0.1,
        fontWeight: FontWeight.w400,
        color: color,
      );

  static TextStyle labelLg({Color? color}) => GoogleFonts.radioCanadaBig(
        fontSize: 14,
        height: 20 / 14,
        letterSpacing: 0.1,
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle labelMd({Color? color}) => GoogleFonts.sourceCodePro(
        fontSize: 12,
        height: 16 / 12,
        letterSpacing: 0.4,
        fontWeight: FontWeight.w500,
        color: color,
      );

  static TextStyle labelSm({Color? color}) => GoogleFonts.sourceCodePro(
        fontSize: 11,
        height: 14 / 11,
        letterSpacing: 0.5,
        fontWeight: FontWeight.w500,
        color: color,
      );

  static TextTheme buildTextTheme({
    required Color onSurface,
    required Color onSurfaceVariant,
  }) {
    return TextTheme(
      displayLarge: displayLg(color: onSurface),
      displayMedium: displayLgMobile(color: onSurface),
      headlineLarge: headlineLg(color: onSurface),
      headlineMedium: headlineMd(color: onSurface),
      headlineSmall: headlineSm(color: onSurface),
      bodyLarge: bodyLg(color: onSurface),
      bodyMedium: bodyMd(color: onSurface),
      bodySmall: bodySm(color: onSurfaceVariant),
      labelLarge: labelLg(color: onSurface),
      labelMedium: labelMd(color: onSurfaceVariant),
      labelSmall: labelSm(color: onSurfaceVariant),
    );
  }
}
