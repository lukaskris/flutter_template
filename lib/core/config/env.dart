/// Environment configuration.
///
/// ponytail: reads compile-time `--dart-define` overrides with safe defaults so
/// the app runs with zero codegen. To switch to envied + .env at build time,
/// annotate these fields with `@Envied()` and run build_runner.
class Env {
  const Env._();

  /// Base URL for the HTTP client. Override at build time:
  /// `flutter run --dart-define=API_BASE_URL=https://api.example.com`.
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://jsonplaceholder.typicode.com',
  );

  static const String appEnv = String.fromEnvironment(
    'APP_ENV',
    defaultValue: 'dev',
  );

  static const int connectTimeoutMs = int.fromEnvironment(
    'CONNECT_TIMEOUT_MS',
    defaultValue: 15000,
  );

  static const int receiveTimeoutMs = int.fromEnvironment(
    'RECEIVE_TIMEOUT_MS',
    defaultValue: 30000,
  );

  static bool get isDebug => appEnv != 'production';
}
