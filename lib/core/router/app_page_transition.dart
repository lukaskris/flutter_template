import 'package:flutter/material.dart';
import 'package:flutter_template/core/animation/app_curve.dart';
import 'package:flutter_template/core/animation/app_duration.dart';
import 'package:go_router/go_router.dart';

/// Builds the [CustomTransitionPage]s used by [GoRouter]. Compositor-friendly
/// (opacity + transform only), short, and consistent across the app.

CustomTransitionPage<void> fadePage({
  required LocalKey key,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: key,
    child: child,
    transitionDuration: AppDuration.pageTransition,
    reverseTransitionDuration: AppDuration.pageTransitionReverse,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: AppCurve.easeOut,
        reverseCurve: AppCurve.easeIn,
      );
      return FadeTransition(opacity: curved, child: child);
    },
  );
}

CustomTransitionPage<void> fadeSlidePage({
  required LocalKey key,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: key,
    child: child,
    transitionDuration: AppDuration.pageTransition,
    reverseTransitionDuration: AppDuration.pageTransitionReverse,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: AppCurve.easeOut,
        reverseCurve: AppCurve.easeIn,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.04, 0),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

/// Push detail page from the right.
CustomTransitionPage<void> slideFromRightPage({
  required LocalKey key,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: key,
    child: child,
    transitionDuration: AppDuration.pageTransition,
    reverseTransitionDuration: AppDuration.pageTransitionReverse,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: AppCurve.emphasize,
      );
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).animate(curved),
        child: child,
      );
    },
  );
}

/// Modal / bottom-sheet style page rising from the bottom.
CustomTransitionPage<void> slideFromBottomPage({
  required LocalKey key,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: key,
    child: child,
    transitionDuration: AppDuration.slow,
    reverseTransitionDuration: AppDuration.normal,
    barrierColor: Colors.black54,
    barrierDismissible: false,
    opaque: false,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: AppCurve.emphasize,
      );
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 1),
          end: Offset.zero,
        ).animate(curved),
        child: child,
      );
    },
  );
}
