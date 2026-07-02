import 'package:flutter/material.dart';

import 'package:flutter_template/core/toast/app_toast_type.dart';
import 'package:flutter_template/core/ui/app_radius.dart';
import 'package:toastification/toastification.dart';

/// Global toast presentation config. Change in one place to re-skin every
/// toast in the app.
@immutable
class AppToastConfig {
  const AppToastConfig({
    this.alignment = Alignment.topCenter,
    this.style = ToastificationStyle.flatColored,
    this.duration = const Duration(seconds: 3),
    this.errorDuration = const Duration(seconds: 4),
    this.borderRadius = AppRadius.md,
    this.showIcon = true,
    this.dismissDirection = DismissDirection.down,
  });

  /// Top-center keeps toasts clear of the keyboard and form inputs on mobile.
  final Alignment alignment;
  final ToastificationStyle style;

  /// Default on-screen time for success/warning/info.
  final Duration duration;

  /// Errors linger a touch longer so they can be read.
  final Duration errorDuration;

  final double borderRadius;
  final bool showIcon;
  final DismissDirection dismissDirection;

  static const AppToastConfig defaultConfig = AppToastConfig();

  Duration durationFor(AppToastType type) =>
      type == AppToastType.error ? errorDuration : duration;
}
