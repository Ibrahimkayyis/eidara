class LocalStorageException implements Exception {
  const LocalStorageException(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => 'LocalStorageException: $message';
}

class RemoteStorageException implements Exception {
  const RemoteStorageException(this.message, [this.code]);

  final String message;
  final String? code;

  @override
  String toString() => 'RemoteStorageException($code): $message';
}

class AuthException implements Exception {
  const AuthException(this.message, [this.code]);

  final String message;
  final String? code;

  @override
  String toString() => 'AuthException($code): $message';
}
