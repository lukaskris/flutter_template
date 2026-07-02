/// Responsive breakpoints (Material 3 window-size classes).
///
/// Compact  : width < 600  (phones)
/// Medium   : 600 <= width < 840 (large phones / small tablets)
/// Expanded : width >= 840 (tablets / desktop-class widths)
abstract final class AppBreakpoints {
  const AppBreakpoints._();

  static const double compactMax = 600;
  static const double mediumMax = 840;

  static bool isCompact(double width) => width < compactMax;
  static bool isMedium(double width) =>
      width >= compactMax && width < mediumMax;
  static bool isExpanded(double width) => width >= mediumMax;
}
