import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/auth/domain/entities/auth_user.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';

/// Parameters required to register a new email and password account.
final class RegisterWithEmailParams {
  const RegisterWithEmailParams({
    required this.fullName,
    required this.email,
    required this.password,
  });

  final String fullName;
  final String email;
  final String password;
}

/// Pure Dart use case for email & password registration (`FR-001`, `SCR-003`).
class RegisterWithEmail implements UseCase<AuthUser, RegisterWithEmailParams> {
  const RegisterWithEmail(this._authRepository);

  final AuthRepository _authRepository;

  @override
  Future<Result<AuthUser>> call(RegisterWithEmailParams params) {
    return _authRepository.registerWithEmail(
      fullName: params.fullName.trim(),
      email: params.email.trim(),
      password: params.password,
    );
  }
}
