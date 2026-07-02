import 'package:flutter_template/core/ui/app_breakpoints.dart';
import 'package:flutter_template/core/ui/app_spacing.dart';

/// Layout measurements shared across responsive containers.
abstract final class AppLayout {
  const AppLayout._();

  static const double compactPadding = AppSpacing.md; // 16
  static const double mediumPadding = AppSpacing.lg; // 24
  static const double expandedPadding = AppSpacing.xl; // 32

  static const double maxFormWidth = 420;
  static const double maxContentWidth = 1080;

  /// Page padding that scales with the available width.
  static double pagePaddingFor(double width) {
    if (AppBreakpoints.isExpanded(width)) return expandedPadding;
    if (AppBreakpoints.isMedium(width)) return mediumPadding;
    return compactPadding;
  }
}
