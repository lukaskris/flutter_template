/// App-wide constants. Keep values that rarely change and have no per-instance
/// meaning here rather than scattering magic literals across features.
abstract final class AppConstants {
  const AppConstants._();

  static const String appName = 'Flutter Template';

  /// Secure storage keys.
  static const String accessTokenKey = 'auth_access_token';
  static const String refreshTokenKey = 'auth_refresh_token';
  static const String userEmailKey = 'auth_user_email';
  static const String rememberMeKey = 'auth_remember_me';

  /// Demo credentials used by the mock auth data source. Remove before wiring a
  /// real backend.
  static const String demoEmail = 'admin@morry.app';
  static const String demoPassword = 'password123';

  /// Pagination defaults shared by list features.
  static const int defaultPageSize = 20;
  static const Duration networkDebounce = Duration(milliseconds: 350);
}
