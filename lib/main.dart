import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_template/app.dart';
import 'package:flutter_template/core/di/injection.dart';
import 'package:flutter_template/core/router/app_router.dart';
import 'package:flutter_template/core/utils/app_logger.dart';

Future<void> main() async {
  await runZonedGuarded<Future<void>>(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      FlutterError.onError = (details) {
        FlutterError.presentError(details);
        AppLogger.error('FlutterError', details.exception, details.stack);
      };

      // Ordered, non-concurrent bloc event processing across the app.
      Bloc.observer = const _AppBlocObserver();
      Bloc.transformer = sequential();

      await configureDependencies();

      runApp(MorryApp(router: getIt<AppRouter>()));
    },
    (error, stack) {
      AppLogger.error('Uncaught zone error', error, stack);
    },
  );
}

class _AppBlocObserver extends BlocObserver {
  const _AppBlocObserver();

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    AppLogger.error('${bloc.runtimeType} error', error, stackTrace);
    super.onError(bloc, error, stackTrace);
  }
}
