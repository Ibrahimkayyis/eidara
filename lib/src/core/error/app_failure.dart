/// Pure Dart failure hierarchy aligned with `Architecture.md` §5.2.
sealed class AppFailure {
  const AppFailure({required this.message, this.code});

  final String message;
  final String? code;
}

final class ValidationFailure extends AppFailure {
  const ValidationFailure({required super.message, super.code});
}

final class AuthenticationFailure extends AppFailure {
  const AuthenticationFailure({required super.message, super.code});
}

final class LocalStorageFailure extends AppFailure {
  const LocalStorageFailure({required super.message, super.code});
}

final class RemoteStorageFailure extends AppFailure {
  const RemoteStorageFailure({required super.message, super.code});
}

final class SyncConflictFailure extends AppFailure {
  const SyncConflictFailure({required super.message, super.code});
}

final class PermissionFailure extends AppFailure {
  const PermissionFailure({required super.message, super.code});
}

final class ExportFailure extends AppFailure {
  const ExportFailure({required super.message, super.code});
}

final class UnknownFailure extends AppFailure {
  const UnknownFailure({required super.message, super.code});
}
