import 'package:flutter_template/core/constants/app_constants.dart';
import 'package:flutter_template/core/error/app_exception.dart';
import 'package:flutter_template/features/auth/data/models/auth_response_model.dart';
import 'package:flutter_template/features/auth/data/models/user_model.dart';

/// Auth remote data source.
///
/// ponytail: mock implementation so the starter runs without a backend. Swap
/// the body for a real `dio.post<Map<String,dynamic>>('/auth/login', ...)` once
/// the endpoint exists — `AuthResponseModel.fromJson` already matches the shape.
class AuthRemoteDataSource {
  const AuthRemoteDataSource();

  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    // Simulated latency to exercise loading states realistically.
    await Future<void>.delayed(const Duration(milliseconds: 700));

    final isDemo =
        email.trim() == AppConstants.demoEmail &&
        password == AppConstants.demoPassword;

    if (!isDemo) {
      throw const UnauthorizedException('Invalid email or password.');
    }

    return const AuthResponseModel(
      token: 'mock.jwt.token',
      user: UserModel(
        id: 'demo-001',
        email: AppConstants.demoEmail,
        name: 'Demo User',
      ),
    );
  }
}
