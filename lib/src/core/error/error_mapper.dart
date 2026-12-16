import 'package:eidara/src/core/error/app_failure.dart';
import 'package:eidara/src/core/error/exceptions.dart';

abstract final class ErrorMapper {
  static AppFailure map(Object error) {
    if (error is AppFailure) return error;
    if (error is LocalStorageException) {
      return LocalStorageFailure(message: error.message);
    }
    if (error is RemoteStorageException) {
      return RemoteStorageFailure(message: error.message, code: error.code);
    }
    if (error is AuthException) {
      return AuthenticationFailure(message: error.message, code: error.code);
    }
    return const UnknownFailure(
      message: 'Terjadi kesalahan tak terduga. Silakan coba lagi.',
    );
  }
}
