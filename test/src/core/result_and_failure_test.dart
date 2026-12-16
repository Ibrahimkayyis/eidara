import 'package:eidara/src/core/error/app_failure.dart';
import 'package:eidara/src/core/error/error_mapper.dart';
import 'package:eidara/src/core/error/exceptions.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/utils/id_generator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Result & ErrorMapper', () {
    test('Success resolves through when()', () {
      const Result<int> result = Success(42);
      expect(result.isSuccess, isTrue);
      expect(result.isError, isFalse);

      final output = result.when(
        success: (value) => value * 2,
        error: (_) => -1,
      );
      expect(output, 84);
    });

    test('ErrorResult maps exceptions cleanly into typed AppFailure', () {
      final local = ErrorMapper.map(const LocalStorageException('disk full'));
      final remote = ErrorMapper.map(
        const RemoteStorageException('offline', 'unavailable'),
      );
      final auth = ErrorMapper.map(
        const AuthException('bad creds', 'invalid-credential'),
      );
      final unknown = ErrorMapper.map(StateError('unexpected'));

      expect(local, isA<LocalStorageFailure>());
      expect(remote, isA<RemoteStorageFailure>());
      expect(auth, isA<AuthenticationFailure>());
      expect(unknown, isA<UnknownFailure>());
    });

    test('UuidGenerator creates distinct non-empty offline IDs', () {
      const generator = UuidGenerator();
      final a = generator.nextId();
      final b = generator.nextId();

      expect(a, isNotEmpty);
      expect(b, isNotEmpty);
      expect(a, isNot(equals(b)));
    });
  });
}
