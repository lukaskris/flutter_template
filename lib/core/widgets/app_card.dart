import 'package:flutter/material.dart';

import 'package:flutter_template/core/ui/app_radius.dart';
import 'package:flutter_template/core/ui/app_spacing.dart';

/// Surface container with a subtle outline + optional tap behaviour.
class AppCard extends StatelessWidget {
  const AppCard({
    required this.child,
    super.key,
    this.onTap,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.radius = AppRadius.lg,
    this.backgroundColor,
    this.borderColor,
    this.inkRipple = true,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color? backgroundColor;
  final Color? borderColor;

  /// Show an ink splash when [onTap] is set. Disable for cards nested in a
  /// tappable ancestor to avoid stacked ripples.
  final bool inkRipple;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
    );

    final container = DecoratedBox(
      decoration: BoxDecoration(
        color: backgroundColor ?? colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor ?? colors.outlineVariant),
      ),
      child: Padding(padding: padding, child: child),
    );

    if (onTap == null) return container;

    if (!inkRipple) {
      return GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: container,
      );
    }

    return Material(
      color: Colors.transparent,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: InkWell(onTap: onTap, customBorder: shape, child: container),
    );
  }
}
