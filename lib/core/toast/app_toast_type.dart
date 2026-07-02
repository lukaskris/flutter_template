import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

/// App-level toast kinds. Decoupled from the toastification package so feature
/// code never imports [ToastificationType] directly.
enum AppToastType { success, error, warning, info }

extension AppToastTypeX on AppToastType {
  ToastificationType get toToastificationType => switch (this) {
    AppToastType.success => ToastificationType.success,
    AppToastType.error => ToastificationType.error,
    AppToastType.warning => ToastificationType.warning,
    AppToastType.info => ToastificationType.info,
  };

  IconData get icon => switch (this) {
    AppToastType.success => Icons.check_circle_outline_rounded,
    AppToastType.error => Icons.error_outline_rounded,
    AppToastType.warning => Icons.warning_amber_rounded,
    AppToastType.info => Icons.info_outline_rounded,
  };

  String get defaultTitle => switch (this) {
    AppToastType.success => 'Success',
    AppToastType.error => 'Something went wrong',
    AppToastType.warning => 'Heads up',
    AppToastType.info => 'Info',
  };
}
