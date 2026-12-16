import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';

/// Parameters required to send a password reset email.
final class SendPasswordResetEmailParams {
  const SendPasswordResetEmailParams({required this.email});

  final String email;
}

/// Pure Dart use case for sending a password reset link (`FR-003`).
class SendPasswordResetEmail
    implements UseCase<void, SendPasswordResetEmailParams> {
  const SendPasswordResetEmail(this._authRepository);

  final AuthRepository _authRepository;

  @override
  Future<Result<void>> call(SendPasswordResetEmailParams params) {
    return _authRepository.sendPasswordResetEmail(email: params.email.trim());
  }
}
