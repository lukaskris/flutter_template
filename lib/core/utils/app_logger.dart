import 'package:flutter/foundation.dart';

import 'package:logger/logger.dart';

/// Thin app logger. No-ops expensive logs in release builds; always avoids
/// `print` so the [avoid_print] lint holds across the codebase.
abstract final class AppLogger {
  const AppLogger._();

  static final Logger _instance = Logger(
    filter: _AppLogFilter(),
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 8,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
  );

  static void debug(dynamic message, [dynamic error, StackTrace? stack]) =>
      _instance.d(message, error: error, stackTrace: stack);

  static void info(dynamic message, [dynamic error, StackTrace? stack]) =>
      _instance.i(message, error: error, stackTrace: stack);

  static void warning(dynamic message, [dynamic error, StackTrace? stack]) =>
      _instance.w(message, error: error, stackTrace: stack);

  static void error(dynamic message, [dynamic error, StackTrace? stack]) =>
      _instance.e(message, error: error, stackTrace: stack);
}

class _AppLogFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    // Verbose logs only in debug/profile — never in release.
    return kDebugMode;
  }
}
