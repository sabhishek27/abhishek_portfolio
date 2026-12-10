/// Responsive layout breakpoints used across web and mobile views.
abstract final class AppBreakpoints {
  static const double mobileMaxWidth = 600.0;
  static const double tabletMaxWidth = 840.0;
  static const double desktopContentMaxWidth = 1120.0;

  static bool isMobile(double width) => width < mobileMaxWidth;
  static bool isTablet(double width) =>
      width >= mobileMaxWidth && width < tabletMaxWidth;
  static bool isDesktop(double width) => width >= tabletMaxWidth;
}
