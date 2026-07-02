import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_template/core/router/app_page_transition.dart';
import 'package:flutter_template/core/router/route_names.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter_template/features/auth/presentation/pages/login_page.dart';
import 'package:flutter_template/features/auth/presentation/pages/splash_page.dart';
import 'package:flutter_template/features/home/presentation/pages/home_page.dart';
import 'package:go_router/go_router.dart';

/// Owns the [GoRouter] and the auth-driven redirect guard.
class AppRouter {
  AppRouter(this._authBloc);

  final AuthBloc _authBloc;

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>(
    debugLabel: 'appRouter',
  );

  late final GoRouter config = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: RouteNames.splash,
    debugLogDiagnostics: false,
    refreshListenable: GoRouterRefreshStream(_authBloc.stream),
    redirect: _redirect,
    routes: [
      GoRoute(
        name: RouteNames.splashName,
        path: RouteNames.splash,
        pageBuilder: (context, state) =>
            fadePage(key: state.pageKey, child: const SplashPage()),
      ),
      GoRoute(
        name: RouteNames.loginName,
        path: RouteNames.login,
        pageBuilder: (context, state) =>
            fadeSlidePage(key: state.pageKey, child: const LoginPage()),
      ),
      GoRoute(
        name: RouteNames.homeName,
        path: RouteNames.home,
        pageBuilder: (context, state) =>
            fadeSlidePage(key: state.pageKey, child: const HomePage()),
      ),
    ],
  );

  String? _redirect(BuildContext context, GoRouterState state) {
    final status = _authBloc.state.status;
    final location = state.matchedLocation;
    final goingToSplash = location == RouteNames.splash;
    final goingToLogin = location == RouteNames.login;

    switch (status) {
      case AuthStatus.initial:
      case AuthStatus.checking:
        // Hold on splash while the session is being resolved.
        return goingToSplash ? null : RouteNames.splash;
      case AuthStatus.authenticated:
        // Never show splash/login once signed in.
        return (goingToSplash || goingToLogin) ? RouteNames.home : null;
      case AuthStatus.unauthenticated:
      case AuthStatus.failure:
        // Not signed in: force /login unless already there. Splash is NOT a
        // valid landing for this status — returning null here strands the user
        // on the splash spinner forever.
        return goingToLogin ? null : RouteNames.login;
    }
  }
}

/// Converts a [Stream] (e.g. a bloc's state stream) into a [Listenable] so
/// [GoRouter] re-evaluates [GoRouter.redirect] whenever new state arrives.
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
