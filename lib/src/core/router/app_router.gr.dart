// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i6;
import 'package:eidara/src/modules/auth/presentation/screens/login_screen.dart'
    as _i1;
import 'package:eidara/src/modules/auth/presentation/screens/register_screen.dart'
    as _i2;
import 'package:eidara/src/modules/auth/presentation/screens/reset_password_screen.dart'
    as _i3;
import 'package:eidara/src/modules/auth/presentation/screens/splash_screen.dart'
    as _i5;
import 'package:eidara/src/modules/workout/presentation/screens/skeleton_home_screen.dart'
    as _i4;

/// generated route for
/// [_i1.LoginScreen]
class LoginRoute extends _i6.PageRouteInfo<void> {
  const LoginRoute({List<_i6.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i1.LoginScreen();
    },
  );
}

/// generated route for
/// [_i2.RegisterScreen]
class RegisterRoute extends _i6.PageRouteInfo<void> {
  const RegisterRoute({List<_i6.PageRouteInfo>? children})
    : super(RegisterRoute.name, initialChildren: children);

  static const String name = 'RegisterRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i2.RegisterScreen();
    },
  );
}

/// generated route for
/// [_i3.ResetPasswordScreen]
class ResetPasswordRoute extends _i6.PageRouteInfo<void> {
  const ResetPasswordRoute({List<_i6.PageRouteInfo>? children})
    : super(ResetPasswordRoute.name, initialChildren: children);

  static const String name = 'ResetPasswordRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i3.ResetPasswordScreen();
    },
  );
}

/// generated route for
/// [_i4.SkeletonHomeScreen]
class SkeletonHomeRoute extends _i6.PageRouteInfo<void> {
  const SkeletonHomeRoute({List<_i6.PageRouteInfo>? children})
    : super(SkeletonHomeRoute.name, initialChildren: children);

  static const String name = 'SkeletonHomeRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i4.SkeletonHomeScreen();
    },
  );
}

/// generated route for
/// [_i5.SplashScreen]
class SplashRoute extends _i6.PageRouteInfo<void> {
  const SplashRoute({List<_i6.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i5.SplashScreen();
    },
  );
}
