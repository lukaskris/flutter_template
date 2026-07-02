import 'package:equatable/equatable.dart';

import 'package:flutter_template/features/auth/domain/entities/user.dart';

/// Snapshot of the current authentication state held by the repository.
class AuthSession extends Equatable {
  const AuthSession({this.isAuthenticated = false, this.user, this.token});

  final bool isAuthenticated;
  final User? user;
  final String? token;

  static const AuthSession unauthenticated = AuthSession();

  AuthSession copyWith({bool? isAuthenticated, User? user, String? token}) {
    return AuthSession(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      user: user ?? this.user,
      token: token ?? this.token,
    );
  }

  @override
  List<Object?> get props => [isAuthenticated, user, token];
}
