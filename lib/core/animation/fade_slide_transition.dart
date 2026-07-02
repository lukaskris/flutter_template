import 'package:flutter/widgets.dart';

import 'package:flutter_template/core/animation/app_curve.dart';
import 'package:flutter_template/core/animation/app_duration.dart';

/// Lightweight fade + small horizontal slide. Compositor-friendly (opacity +
/// transform only). Used as the default route transition for forward pushes.
class FadeSlideTransition extends StatelessWidget {
  const FadeSlideTransition({
    required this.animation,
    required this.child,
    super.key,
    this.slideOffset = 0.04,
  });

  final Animation<double> animation;
  final Widget child;

  /// Fractional horizontal offset at the start of the transition.
  final double slideOffset;

  @override
  Widget build(BuildContext context) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: AppCurve.easeOut,
      reverseCurve: AppCurve.easeIn,
    );

    return FadeTransition(
      opacity: curved,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: Offset(slideOffset, 0),
          end: Offset.zero,
        ).animate(curved),
        child: child,
      ),
    );
  }
}

/// Builds a [FadeSlideTransition] suitable for [CustomTransitionPage].
FadeSlideTransition fadeSlideTransitionBuilder({
  required Animation<double> animation,
  required Widget child,
}) {
  return FadeSlideTransition(animation: animation, child: child);
}

/// Convenience duration constants for transitions — re-exported so router files
/// import animation config from one place.
const Duration kPageTransitionDuration = AppDuration.pageTransition;
const Duration kPageTransitionReverseDuration =
    AppDuration.pageTransitionReverse;
