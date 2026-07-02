import 'package:flutter_template/features/auth/domain/repositories/auth_repository.dart';

/// Clears the active session.
class LogoutUseCase {
  const LogoutUseCase(this._repository);

  final AuthRepository _repository;

  Future<void> call() => _repository.logout();
}
