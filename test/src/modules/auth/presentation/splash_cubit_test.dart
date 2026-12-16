import 'package:bloc_test/bloc_test.dart';
import 'package:eidara/src/modules/auth/domain/entities/auth_user.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/auth/domain/usecases/check_auth_session.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/splash_cubit.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/splash_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository;

void main() {
  late _MockAuthRepository authRepository;
  late CheckAuthSession checkAuthSession;

  setUp(() {
    authRepository = _MockAuthRepository();
    checkAuthSession = CheckAuthSession(authRepository);
  });

  group('SplashCubit', () {
    const testUser = AuthUser(uid: 'u-123', email: 'athlete@eidara.app');

    blocTest<SplashCubit, SplashState>(
      'emits loading then authenticated when a session exists',
      setUp: () {
        when(() => authRepository.currentUser).thenReturn(testUser);
      },
      build: () =>
          SplashCubit(checkAuthSession, minimumDuration: Duration.zero),
      act: (cubit) => cubit.initialize(),
      expect: () => const [
        SplashState.loading(),
        SplashState.authenticated(testUser),
      ],
    );

    blocTest<SplashCubit, SplashState>(
      'emits loading then unauthenticated when no session exists',
      setUp: () {
        when(() => authRepository.currentUser).thenReturn(null);
      },
      build: () =>
          SplashCubit(checkAuthSession, minimumDuration: Duration.zero),
      act: (cubit) => cubit.initialize(),
      expect: () => const [
        SplashState.loading(),
        SplashState.unauthenticated(),
      ],
    );

    blocTest<SplashCubit, SplashState>(
      'emits failure when session check throws and recovers on retry',
      setUp: () {
        var attempt = 0;
        when(() => authRepository.currentUser).thenAnswer((_) {
          attempt++;
          if (attempt == 1) {
            throw StateError('bootstrap failure');
          }
          return testUser;
        });
      },
      build: () =>
          SplashCubit(checkAuthSession, minimumDuration: Duration.zero),
      act: (cubit) async {
        await cubit.initialize();
        await cubit.initialize();
      },
      expect: () => const [
        SplashState.loading(),
        SplashState.failure(
          'Failed to inspect current authentication session.',
        ),
        SplashState.loading(),
        SplashState.authenticated(testUser),
      ],
    );

    test('default minimum duration is 1.2 seconds', () {
      expect(
        SplashCubit.defaultMinimumDuration,
        const Duration(milliseconds: 1200),
      );
    });
  });
}
