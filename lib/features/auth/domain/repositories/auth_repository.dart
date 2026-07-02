import 'package:flutter_template/core/network/api_result.dart';
import 'package:flutter_template/features/auth/domain/entities/auth_session.dart';
import 'package:flutter_template/features/auth/domain/entities/user.dart';

/// Authentication contract owned by the domain layer. The data layer provides
/// the implementation; usecases and blocs depend on this abstraction.
abstract interface class AuthRepository {
  /// Authenticates with [email]/[password]. On success, persists the session
  /// locally so the next launch can restore it.
  Future<ApiResult<User>> login({
    required String email,
    required String password,
  });

  /// Clears the persisted session (token, user).
  Future<void> logout();

  /// Reads the persisted session, if any. Used at startup to decide routing.
  Future<AuthSession> currentSession();
}
