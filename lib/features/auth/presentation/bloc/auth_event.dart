import 'package:equatable/equatable.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => const [];
}

/// Boot event — triggers a session check at startup.
final class AuthStarted extends AuthEvent {
  const AuthStarted();
}

/// Re-evaluates the persisted session (e.g. after a manual refresh).
final class AuthSessionCheckRequested extends AuthEvent {
  const AuthSessionCheckRequested();
}

/// Attempts a credential login.
final class AuthLoginRequested extends AuthEvent {
  const AuthLoginRequested({
    required this.email,
    required this.password,
    this.rememberMe = false,
  });

  final String email;
  final String password;
  final bool rememberMe;

  @override
  List<Object?> get props => [email, password, rememberMe];
}

/// Clears the active session.
final class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}
