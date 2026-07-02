import 'package:flutter_template/core/error/app_exception.dart';
import 'package:flutter_template/core/network/api_result.dart';
import 'package:flutter_template/features/auth/domain/entities/user.dart';
import 'package:flutter_template/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_template/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late _MockAuthRepository repository;
  late LoginUseCase useCase;

  const params = LoginParams(email: 'admin@morry.app', password: 'password123');
  final user = const User(id: '1', email: 'admin@morry.app', name: 'Demo');

  setUp(() {
    repository = _MockAuthRepository();
    useCase = LoginUseCase(repository);
  });

  test('returns ApiSuccess<User> when repository login succeeds', () async {
    when(
      () => repository.login(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) async => ApiSuccess(user));

    final result = await useCase(params);

    expect(result, isA<ApiSuccess<User>>());
    expect((result as ApiSuccess<User>).data, user);
    verify(
      () => repository.login(email: params.email, password: params.password),
    ).called(1);
  });

  test('returns ApiFailure<User> when repository returns a failure', () async {
    const failure = UnauthorizedException();
    when(
      () => repository.login(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) async => const ApiFailure<User>(failure));

    final result = await useCase(params);

    expect(result, isA<ApiFailure<User>>());
    expect((result as ApiFailure<User>).error, failure);
  });

  test('propagates the same params to the repository unchanged', () async {
    when(
      () => repository.login(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) async => ApiSuccess(user));

    await useCase(params);

    verify(
      () => repository.login(email: 'admin@morry.app', password: 'password123'),
    ).called(1);
  });
}
