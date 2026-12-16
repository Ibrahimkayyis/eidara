import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/auth/domain/entities/auth_user.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';

/// Parameters required to sign in with email and password.
final class SignInWithEmailParams {
  const SignInWithEmailParams({required this.email, required this.password});

  final String email;
  final String password;
}

/// Pure Dart use case for email & password sign-in (`FR-001`).
class SignInWithEmail implements UseCase<AuthUser, SignInWithEmailParams> {
  const SignInWithEmail(this._authRepository);

  final AuthRepository _authRepository;

  @override
  Future<Result<AuthUser>> call(SignInWithEmailParams params) {
    return _authRepository.signInWithEmail(
      email: params.email.trim(),
      password: params.password,
    );
  }
}
