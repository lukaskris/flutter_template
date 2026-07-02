import 'package:bloc/bloc.dart';

import 'package:flutter_template/core/network/api_result.dart';
import 'package:flutter_template/features/auth/domain/entities/user.dart';
import 'package:flutter_template/features/auth/domain/usecases/check_session_usecase.dart';
import 'package:flutter_template/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter_template/features/auth/domain/usecases/logout_usecase.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_event.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._loginUseCase, this._logoutUseCase, this._checkSessionUseCase)
    : super(const AuthState()) {
    on<AuthStarted>(_onStarted);
    on<AuthSessionCheckRequested>(_onSessionCheckRequested);
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);

    // Kick off the initial session check as soon as the bloc is created so the
    // router can branch on the first build.
    add(const AuthStarted());
  }

  final LoginUseCase _loginUseCase;
  final LogoutUseCase _logoutUseCase;
  final CheckSessionUseCase _checkSessionUseCase;

  Future<void> _onStarted(AuthStarted _, Emitter<AuthState> emit) async {
    add(const AuthSessionCheckRequested());
  }

  Future<void> _onSessionCheckRequested(
    AuthSessionCheckRequested _,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.checking, message: null));
    final session = await _checkSessionUseCase();
    if (session.isAuthenticated) {
      emit(
        state.copyWith(
          status: AuthStatus.authenticated,
          user: session.user,
          message: null,
        ),
      );
    } else {
      emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          user: null,
          message: null,
        ),
      );
    }
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      state.copyWith(
        isSubmitting: true,
        status: AuthStatus.unauthenticated,
        message: null,
      ),
    );
    final result = await _loginUseCase(
      LoginParams(email: event.email, password: event.password),
    );
    switch (result) {
      case ApiSuccess<User>(:final data):
        emit(
          state.copyWith(
            status: AuthStatus.authenticated,
            user: data,
            isSubmitting: false,
            message: null,
          ),
        );
      case ApiFailure<User>(:final error):
        emit(
          state.copyWith(
            status: AuthStatus.failure,
            isSubmitting: false,
            message: error.message,
          ),
        );
    }
  }

  Future<void> _onLogoutRequested(
    AuthLogoutRequested _,
    Emitter<AuthState> emit,
  ) async {
    await _logoutUseCase();
    emit(
      state.copyWith(
        status: AuthStatus.unauthenticated,
        user: null,
        message: null,
      ),
    );
  }
}
