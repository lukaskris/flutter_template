import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_template/core/error/app_exception.dart';
import 'package:flutter_template/core/network/api_result.dart';
import 'package:flutter_template/features/auth/domain/entities/auth_session.dart';
import 'package:flutter_template/features/auth/domain/entities/user.dart';
import 'package:flutter_template/features/auth/domain/usecases/check_session_usecase.dart';
import 'package:flutter_template/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter_template/features/auth/domain/usecases/logout_usecase.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_event.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockLoginUseCase extends Mock implements LoginUseCase {}

class _MockLogoutUseCase extends Mock implements LogoutUseCase {}

class _MockCheckSessionUseCase extends Mock implements CheckSessionUseCase {}

void main() {
  const user = User(id: '1', email: 'admin@morry.app', name: 'Demo');
  final authenticatedSession = const AuthSession(
    isAuthenticated: true,
    user: user,
  );

  late _MockLoginUseCase login;
  late _MockLogoutUseCase logout;
  late _MockCheckSessionUseCase check;

  setUp(() {
    // Mirror main.dart so event processing is ordered (no concurrent handlers).
    Bloc.transformer = sequential();
    login = _MockLoginUseCase();
    logout = _MockLogoutUseCase();
    check = _MockCheckSessionUseCase();
    registerFallbackValue(const LoginParams(email: 'x@y.z', password: 'pw'));
    // Default: no persisted session, logout no-op.
    when(
      () => check.call(),
    ).thenAnswer((_) async => AuthSession.unauthenticated);
    when(() => logout.call()).thenAnswer((_) async {});
  });

  blocTest<AuthBloc, AuthState>(
    'emits checking then authenticated when a session is restored',
    setUp: () {
      when(() => check.call()).thenAnswer((_) async => authenticatedSession);
    },
    build: () => AuthBloc(login, logout, check),
    act: (bloc) async =>
        await Future<void>.delayed(const Duration(milliseconds: 50)),
    expect: () => [
      const AuthState(status: AuthStatus.checking),
      const AuthState(status: AuthStatus.authenticated, user: user),
    ],
  );

  blocTest<AuthBloc, AuthState>(
    'emits submitting then authenticated on successful login',
    setUp: () {
      when(
        () => login.call(any()),
      ).thenAnswer((_) async => const ApiSuccess(user));
    },
    build: () => AuthBloc(login, logout, check),
    act: (bloc) async {
      // Let the constructor-fired session check settle first so the captured
      // stream is startup emissions followed by login emissions.
      await Future<void>.delayed(const Duration(milliseconds: 50));
      bloc.add(
        const AuthLoginRequested(
          email: 'admin@morry.app',
          password: 'password123',
        ),
      );
    },
    skip: 2, // skip the startup checking + unauthenticated emissions
    wait: const Duration(milliseconds: 50),
    expect: () => [
      const AuthState(status: AuthStatus.unauthenticated, isSubmitting: true),
      const AuthState(status: AuthStatus.authenticated, user: user),
    ],
    verify: (bloc) {
      verify(
        () => login.call(
          const LoginParams(email: 'admin@morry.app', password: 'password123'),
        ),
      ).called(1);
    },
  );

  blocTest<AuthBloc, AuthState>(
    'emits submitting then failure on a rejected login',
    setUp: () {
      when(() => login.call(any())).thenAnswer(
        (_) async => const ApiFailure<User>(
          UnauthorizedException('Invalid email or password.'),
        ),
      );
    },
    build: () => AuthBloc(login, logout, check),
    act: (bloc) async {
      await Future<void>.delayed(const Duration(milliseconds: 50));
      bloc.add(
        const AuthLoginRequested(email: 'admin@morry.app', password: 'wrong'),
      );
    },
    skip: 2,
    wait: const Duration(milliseconds: 50),
    expect: () => [
      const AuthState(status: AuthStatus.unauthenticated, isSubmitting: true),
      const AuthState(
        status: AuthStatus.failure,
        message: 'Invalid email or password.',
      ),
    ],
  );

  blocTest<AuthBloc, AuthState>(
    'clears the session on logout',
    setUp: () {
      when(() => check.call()).thenAnswer((_) async => authenticatedSession);
    },
    build: () => AuthBloc(login, logout, check),
    act: (bloc) async {
      await Future<void>.delayed(const Duration(milliseconds: 50));
      bloc.add(const AuthLogoutRequested());
      await Future<void>.delayed(const Duration(milliseconds: 50));
    },
    expect: () => [
      const AuthState(status: AuthStatus.checking),
      const AuthState(status: AuthStatus.authenticated, user: user),
      const AuthState(status: AuthStatus.unauthenticated),
    ],
    verify: (bloc) {
      verify(() => logout.call()).called(1);
    },
  );
}
