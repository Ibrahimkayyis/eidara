import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/auth/domain/usecases/check_auth_session.dart';
import 'package:eidara/src/modules/auth/domain/usecases/register_with_email.dart';
import 'package:eidara/src/modules/auth/domain/usecases/send_password_reset_email.dart';
import 'package:eidara/src/modules/auth/domain/usecases/sign_in_with_apple.dart';
import 'package:eidara/src/modules/auth/domain/usecases/sign_in_with_email.dart';
import 'package:eidara/src/modules/auth/domain/usecases/sign_in_with_google.dart';
import 'package:eidara/src/modules/auth/domain/usecases/sign_out.dart';
import 'package:injectable/injectable.dart';

@module
abstract class AuthInjectionModule {
  @injectable
  CheckAuthSession checkAuthSession(AuthRepository authRepository) =>
      CheckAuthSession(authRepository);

  @injectable
  SignInWithEmail signInWithEmail(AuthRepository authRepository) =>
      SignInWithEmail(authRepository);

  @injectable
  RegisterWithEmail registerWithEmail(AuthRepository authRepository) =>
      RegisterWithEmail(authRepository);

  @injectable
  SignInWithGoogle signInWithGoogle(AuthRepository authRepository) =>
      SignInWithGoogle(authRepository);

  @injectable
  SignInWithApple signInWithApple(AuthRepository authRepository) =>
      SignInWithApple(authRepository);

  @injectable
  SendPasswordResetEmail sendPasswordResetEmail(
    AuthRepository authRepository,
  ) => SendPasswordResetEmail(authRepository);

  @injectable
  SignOut signOut(AuthRepository authRepository) => SignOut(authRepository);
}
