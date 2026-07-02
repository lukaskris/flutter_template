import 'package:flutter/animation.dart';

/// Centralized motion curves. Use compositor-friendly motion only.
abstract final class AppCurve {
  const AppCurve._();

  static const Curve easeOut = Curves.easeOutCubic;
  static const Curve easeIn = Curves.easeInCubic;
  static const Curve emphasize = Curves.easeOutQuart;

  /// Standard deceleration for incoming content.
  static const Curve standardDecelerate = Cubic(0.16, 1, 0.3, 1);
}
