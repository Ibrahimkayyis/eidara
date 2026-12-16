import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';

/// Pure Dart use case for signing out and closing active user local boxes.
class SignOut implements UseCase<void, NoParams> {
  const SignOut(this._authRepository);

  final AuthRepository _authRepository;

  @override
  Future<Result<void>> call(NoParams params) {
    return _authRepository.signOut();
  }
}
