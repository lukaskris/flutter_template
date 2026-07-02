import 'package:dio/dio.dart';
import 'package:flutter_template/core/network/dio_client.dart';
import 'package:flutter_template/core/router/app_router.dart';
import 'package:flutter_template/core/storage/secure_storage_service.dart';
import 'package:flutter_template/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:flutter_template/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_template/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_template/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_template/features/auth/domain/usecases/check_session_usecase.dart';
import 'package:flutter_template/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter_template/features/auth/domain/usecases/logout_usecase.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:get_it/get_it.dart';

/// Service locator.
///
/// ponytail: manual registration compiles with zero codegen and keeps the graph
/// explicit. To switch to injectable, annotate these classes with @injectable,
/// run build_runner, and replace the body with `getIt = await InjectableInit()`.
final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // Core infra -------------------------------------------------------------
  getIt.registerLazySingleton<SecureStorageService>(
    () => SecureStorageServiceImpl(),
  );
  getIt.registerLazySingleton<Dio>(
    () => createDio(secureStorage: getIt<SecureStorageService>()),
  );

  // Auth feature -----------------------------------------------------------
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => const AuthRemoteDataSource(),
  );
  getIt.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSource(getIt<SecureStorageService>()),
  );
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      getIt<AuthRemoteDataSource>(),
      getIt<AuthLocalDataSource>(),
    ),
  );

  getIt.registerFactory<LoginUseCase>(
    () => LoginUseCase(getIt<AuthRepository>()),
  );
  getIt.registerFactory<LogoutUseCase>(
    () => LogoutUseCase(getIt<AuthRepository>()),
  );
  getIt.registerFactory<CheckSessionUseCase>(
    () => CheckSessionUseCase(getIt<AuthRepository>()),
  );

  // Global, app-level bloc — shared by the router and every screen.
  getIt.registerLazySingleton<AuthBloc>(
    () => AuthBloc(
      getIt<LoginUseCase>(),
      getIt<LogoutUseCase>(),
      getIt<CheckSessionUseCase>(),
    ),
  );

  // Router depends on the auth bloc for redirect decisions.
  getIt.registerLazySingleton<AppRouter>(() => AppRouter(getIt<AuthBloc>()));
}
