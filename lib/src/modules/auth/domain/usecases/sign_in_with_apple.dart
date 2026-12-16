import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/auth/domain/entities/auth_user.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';

/// Pure Dart use case for Apple Sign-In (`FR-006`).
class SignInWithApple implements UseCase<AuthUser, NoParams> {
  const SignInWithApple(this._authRepository);

  final AuthRepository _authRepository;

  @override
  Future<Result<AuthUser>> call(NoParams params) {
    return _authRepository.signInWithApple();
  }
}
