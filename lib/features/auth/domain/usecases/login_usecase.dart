import 'package:equatable/equatable.dart';

import 'package:flutter_template/core/network/api_result.dart';
import 'package:flutter_template/features/auth/domain/entities/user.dart';
import 'package:flutter_template/features/auth/domain/repositories/auth_repository.dart';

class LoginParams extends Equatable {
  const LoginParams({required this.email, required this.password});

  final String email;
  final String password;

  @override
  List<Object?> get props => [email, password];
}

/// Authenticates a user. Thin orchestration over [AuthRepository] — keeps
/// business-rule hooks (rate limiting, analytics) out of the bloc.
class LoginUseCase {
  const LoginUseCase(this._repository);

  final AuthRepository _repository;

  Future<ApiResult<User>> call(LoginParams params) {
    return _repository.login(email: params.email, password: params.password);
  }
}
