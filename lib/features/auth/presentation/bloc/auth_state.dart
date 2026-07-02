import 'package:equatable/equatable.dart';

import 'package:flutter_template/features/auth/domain/entities/user.dart';

enum AuthStatus { initial, checking, authenticated, unauthenticated, failure }

class AuthState extends Equatable {
  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.message,
    this.isSubmitting = false,
  });

  final AuthStatus status;
  final User? user;

  /// User-friendly message for one-shot UI side effects (toast). `null` = none.
  final String? message;
  final bool isSubmitting;

  AuthState copyWith({
    AuthStatus? status,
    Object? user = _sentinel,
    Object? message = _sentinel,
    bool? isSubmitting,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: identical(user, _sentinel) ? this.user : user as User?,
      message: identical(message, _sentinel)
          ? this.message
          : message as String?,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }

  @override
  List<Object?> get props => [status, user, message, isSubmitting];
}

const Object _sentinel = Object();
