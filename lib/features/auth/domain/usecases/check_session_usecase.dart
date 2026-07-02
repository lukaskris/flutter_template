import 'package:flutter_template/features/auth/domain/entities/auth_session.dart';
import 'package:flutter_template/features/auth/domain/repositories/auth_repository.dart';

/// Returns the persisted session at startup so routing can branch without a
/// network round-trip.
class CheckSessionUseCase {
  const CheckSessionUseCase(this._repository);

  final AuthRepository _repository;

  Future<AuthSession> call() => _repository.currentSession();
}
