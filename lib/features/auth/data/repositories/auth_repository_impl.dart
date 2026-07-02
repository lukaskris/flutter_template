import 'package:flutter_template/core/error/app_exception.dart';
import 'package:flutter_template/core/network/api_result.dart';
import 'package:flutter_template/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:flutter_template/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_template/features/auth/domain/entities/auth_session.dart';
import 'package:flutter_template/features/auth/domain/entities/user.dart';
import 'package:flutter_template/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remote, this._local);

  final AuthRemoteDataSource _remote;
  final AuthLocalDataSource _local;

  @override
  Future<ApiResult<User>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _remote.login(email: email, password: password);
      await _local.saveSession(response);
      return ApiSuccess(response.user);
    } on AppException catch (error) {
      return ApiFailure(error);
    } catch (_) {
      return const ApiFailure(UnknownException());
    }
  }

  @override
  Future<void> logout() => _local.clearSession();

  @override
  Future<AuthSession> currentSession() => _local.readSession();
}
