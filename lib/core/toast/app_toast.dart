import 'package:flutter/material.dart';

import 'package:flutter_template/core/toast/app_toast_config.dart';
import 'package:flutter_template/core/toast/app_toast_type.dart';
import 'package:toastification/toastification.dart';

/// Global toast facade. Call from BlocListeners, repository error handlers or
/// the root error boundary — anywhere after [ToastificationWrapper] is mounted.
///
/// Never call from the domain layer.
abstract final class AppToast {
  const AppToast._();

  /// Override in tests or at startup to re-skin globally.
  static AppToastConfig config = AppToastConfig.defaultConfig;

  static ToastificationItem success(String message, {String? title}) =>
      _show(AppToastType.success, message, title);

  static ToastificationItem error(String message, {String? title}) =>
      _show(AppToastType.error, message, title);

  static ToastificationItem warning(String message, {String? title}) =>
      _show(AppToastType.warning, message, title);

  static ToastificationItem info(String message, {String? title}) =>
      _show(AppToastType.info, message, title);

  static ToastificationItem _show(
    AppToastType type,
    String message,
    String? title,
  ) {
    return toastification.show(
      type: type.toToastificationType,
      style: config.style,
      alignment: config.alignment,
      title: Text(
        title ?? type.defaultTitle,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      description: Text(message),
      icon: Icon(type.icon),
      showIcon: config.showIcon,
      autoCloseDuration: config.durationFor(type),
      borderRadius: BorderRadius.circular(config.borderRadius),
      showProgressBar: false,
    );
  }
}
