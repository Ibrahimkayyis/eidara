import 'package:eidara/src/core/error/app_failure.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/auth/domain/entities/auth_user.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';

/// Pure Dart use case checking whether an authenticated user session exists.
class CheckAuthSession implements UseCase<AuthUser?, NoParams> {
  const CheckAuthSession(this._authRepository);

  final AuthRepository _authRepository;

  @override
  Future<Result<AuthUser?>> call(NoParams params) async {
    try {
      return Success(_authRepository.currentUser);
    } on Object {
      return const ErrorResult(
        UnknownFailure(
          message: 'Failed to inspect current authentication session.',
        ),
      );
    }
  }
}
