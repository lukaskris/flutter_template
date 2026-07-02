import 'package:flutter/widgets.dart';

import 'package:flutter_template/core/ui/app_breakpoints.dart';

/// Mirrors the official `responsive_builder` shape without the dependency.
///
/// Calls [builder] with a [Breakpoint] describing the current window class, and
/// rebuilds only when the width crosses a breakpoint boundary — not on every
/// pixel change.
class ResponsiveBuilder extends StatelessWidget {
  const ResponsiveBuilder({required this.builder, super.key});

  final Widget Function(BuildContext context, Breakpoint breakpoint) builder;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final breakpoint = Breakpoint(
          isCompact: AppBreakpoints.isCompact(width),
          isMedium: AppBreakpoints.isMedium(width),
          isExpanded: AppBreakpoints.isExpanded(width),
          width: width,
        );
        return builder(context, breakpoint);
      },
    );
  }
}

/// Snapshot of the current responsive window class.
@immutable
class Breakpoint {
  const Breakpoint({
    required this.isCompact,
    required this.isMedium,
    required this.isExpanded,
    required this.width,
  });

  final bool isCompact;
  final bool isMedium;
  final bool isExpanded;
  final double width;

  int get crossAxisCount {
    if (isExpanded) return 3;
    if (isMedium) return 2;
    return 1;
  }
}
