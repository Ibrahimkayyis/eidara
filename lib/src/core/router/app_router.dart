import 'package:auto_route/auto_route.dart';
import 'package:eidara/src/core/router/app_router.gr.dart';
import 'package:eidara/src/core/router/guards/auth_guard.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  AppRouter(this._authGuard);

  final AuthGuard _authGuard;

  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, path: '/splash', initial: true),
    AutoRoute(page: LoginRoute.page, path: '/login'),
    AutoRoute(page: RegisterRoute.page, path: '/register'),
    AutoRoute(page: ResetPasswordRoute.page, path: '/reset-password'),
    AutoRoute(
      page: OnboardingProfileRoute.page,
      path: '/onboarding/profile',
      guards: [_authGuard],
    ),
    AutoRoute(
      page: TrainingGoalRoute.page,
      path: '/onboarding/goal',
      guards: [_authGuard],
    ),
    AutoRoute(
      page: ExperienceLevelRoute.page,
      path: '/onboarding/level',
      guards: [_authGuard],
    ),
    AutoRoute(
      page: WeeklyScheduleRoute.page,
      path: '/onboarding/schedule',
      guards: [_authGuard],
    ),
    AutoRoute(
      page: ProgramPreviewRoute.page,
      path: '/onboarding/preview',
      guards: [_authGuard],
    ),
    AutoRoute(
      page: ProgramBuilderRoute.page,
      path: '/onboarding/builder',
      guards: [_authGuard],
    ),
    AutoRoute(
      page: ExerciseCatalogPickerRoute.page,
      path: '/onboarding/builder/catalog',
      guards: [_authGuard],
    ),
    AutoRoute(
      page: WelcomeRoute.page,
      path: '/onboarding/welcome',
      guards: [_authGuard],
    ),
    AutoRoute(
      page: SkeletonHomeRoute.page,
      path: '/home',
      guards: [_authGuard],
    ),
  ];
}
