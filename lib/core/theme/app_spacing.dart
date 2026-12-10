import 'package:flutter/widgets.dart';

/// Spacing, radius, and animation timing tokens matching the Stitch spec.
abstract final class AppSpacing {
  static const double gutterXs = 4.0;
  static const double gutterSm = 8.0;
  static const double gutterMd = 16.0;
  static const double gutterLg = 24.0;
  static const double gutterXl = 32.0;
  static const double section = 64.0;
  static const double pageMargin = 24.0;

  static const double radiusSm = 4.0;
  static const double radiusDefault = 6.0;
  static const double radiusMd = 8.0;
  static const double radiusLg = 12.0;
  static const double radiusXl = 16.0;
  static const double radiusFull = 9999.0;

  static const Duration stateChangeDuration = Duration(milliseconds: 150);
  static const Duration surfaceEnterDuration = Duration(milliseconds: 480);
  static const Duration themeSwitchDuration = Duration(milliseconds: 250);
  static const Curve surfaceEnterCurve = Cubic(0.22, 1.0, 0.36, 1.0);
}
