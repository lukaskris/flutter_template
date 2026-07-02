import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_template/core/constants/app_constants.dart';
import 'package:flutter_template/core/di/injection.dart';
import 'package:flutter_template/core/router/app_router.dart';
import 'package:flutter_template/core/theme/app_theme.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:toastification/toastification.dart';

/// Root widget. Wires the global [AuthBloc], Material 3 themes, the go_router
/// config, and the [ToastificationWrapper] so toasts can fire from anywhere.
class MorryApp extends StatelessWidget {
  const MorryApp({required this.router, super.key});

  final AppRouter router;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<AuthBloc>(),
      child: MaterialApp.router(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        routerConfig: router.config,
        builder: (context, child) {
          return ToastificationWrapper(child: child ?? const SizedBox.shrink());
        },
      ),
    );
  }
}
