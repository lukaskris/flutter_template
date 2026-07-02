import 'package:flutter/widgets.dart';

import 'package:flutter_template/core/ui/app_breakpoints.dart';
import 'package:flutter_template/core/ui/app_layout.dart';

/// Lightweight [BuildContext] helpers for responsive layout.
///
/// Uses [MediaQuery.sizeOf] / [MediaQuery.paddingOf] to avoid subscribing to
/// the full [MediaQuery] and triggering rebuilds on unrelated changes.
extension BuildContextResponsiveX on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  EdgeInsets get viewPadding => MediaQuery.paddingOf(this);
  double get bottomInset => MediaQuery.viewInsetsOf(this).bottom;

  bool get isCompact => AppBreakpoints.isCompact(screenWidth);
  bool get isMedium => AppBreakpoints.isMedium(screenWidth);
  bool get isExpanded => AppBreakpoints.isExpanded(screenWidth);
  bool get isTablet => screenWidth >= AppBreakpoints.compactMax;

  /// Recommended number of columns for a responsive grid at the current width.
  int get gridColumns {
    if (AppBreakpoints.isExpanded(screenWidth)) return 3;
    if (AppBreakpoints.isMedium(screenWidth)) return 2;
    return 1;
  }

  double get pagePadding => AppLayout.pagePaddingFor(screenWidth);

  /// Hides the soft keyboard if present.
  void unfocus() => FocusScope.of(this).unfocus();
}
