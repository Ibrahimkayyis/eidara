import 'package:auto_route/auto_route.dart';
import 'package:eidara/src/core/router/app_router.gr.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

/// Redirects unauthenticated users to [LoginRoute] (`Tech_Stack.md` §9.2 step 3).
@lazySingleton
class AuthGuard extends AutoRouteGuard {
  const AuthGuard(this._authRepository);

  final AuthRepository _authRepository;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (_authRepository.currentUser != null) {
      resolver.next();
    } else {
      resolver.redirectUntil(const LoginRoute());
    }
  }
}
