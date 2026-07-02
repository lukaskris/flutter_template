import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_template/core/widgets/app_password_field.dart';
import 'package:flutter_template/core/widgets/app_text_field.dart';
import 'package:flutter_template/features/auth/domain/entities/auth_session.dart';
import 'package:flutter_template/features/auth/domain/usecases/check_session_usecase.dart';
import 'package:flutter_template/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter_template/features/auth/domain/usecases/logout_usecase.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_template/features/auth/presentation/pages/login_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockLoginUseCase extends Mock implements LoginUseCase {}

class _MockLogoutUseCase extends Mock implements LogoutUseCase {}

class _MockCheckSessionUseCase extends Mock implements CheckSessionUseCase {}

void main() {
  late AuthBloc authBloc;

  setUp(() {
    final login = _MockLoginUseCase();
    final logout = _MockLogoutUseCase();
    final check = _MockCheckSessionUseCase();

    when(
      () => check.call(),
    ).thenAnswer((_) async => AuthSession.unauthenticated);
    when(() => logout.call()).thenAnswer((_) async {});

    authBloc = AuthBloc(login, logout, check);
  });

  tearDown(() => authBloc.close());

  testWidgets('renders the heading and form fields', (tester) async {
    await tester.pumpWidget(_app(authBloc));
    await tester.pump();

    expect(find.text('Welcome back'), findsOneWidget);
    // AppPasswordField composes an AppTextField, so there are two in total.
    expect(find.byType(AppTextField), findsNWidgets(2));
    expect(find.byType(AppPasswordField), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });

  testWidgets('sign-in button is disabled until the form is valid', (
    tester,
  ) async {
    await tester.pumpWidget(_app(authBloc));
    await tester.pump();

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull); // empty form -> disabled

    // The demo-credentials hint sits below the fold on the 800x600 surface.
    await tester.ensureVisible(find.text('Fill demo credentials'));
    await tester.tap(find.text('Fill demo credentials'));
    await tester.pumpAndSettle();

    final enabledButton = tester.widget<FilledButton>(
      find.byType(FilledButton),
    );
    expect(enabledButton.onPressed, isNotNull); // valid form -> enabled
  });
}

Widget _app(AuthBloc authBloc) {
  return MaterialApp(
    home: BlocProvider.value(value: authBloc, child: const LoginPage()),
  );
}
