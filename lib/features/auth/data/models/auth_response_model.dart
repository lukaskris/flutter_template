import 'package:flutter_template/features/auth/data/models/user_model.dart';

/// Wraps the login response: the access token plus the authenticated user.
class AuthResponseModel {
  const AuthResponseModel({required this.token, required this.user});

  final String token;
  final UserModel user;

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      token: (json['token'] ?? '').toString(),
      user: UserModel.fromJson(
        (json['user'] as Map<String, dynamic>?) ?? const {},
      ),
    );
  }

  Map<String, dynamic> toJson() => {'token': token, 'user': user.toJson()};
}
