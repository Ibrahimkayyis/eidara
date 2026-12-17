import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:eidara/src/core/error/app_failure.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/modules/auth/domain/entities/auth_user.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/auth_cubit.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository;

void main() {
  late _MockAuthRepository authRepository;
  const testUser = AuthUser(uid: 'u1', email: 'athlete@eidara.app');

  setUp(() {
    authRepository = _MockAuthRepository();
  });

  group('AuthCubit', () {
    blocTest<AuthCubit, AuthState>(
      'signInWithEmail trims email and emits [loading, authenticated]',
      setUp: () {
        when(
          () => authRepository.signInWithEmail(
            email: 'athlete@eidara.app',
            password: 'password123',
          ),
        ).thenAnswer((_) async => const Success(testUser));
      },
      build: () => AuthCubit.fromRepository(authRepository),
      act: (cubit) => cubit.signInWithEmail(
        email: '  athlete@eidara.app  ',
        password: 'password123',
      ),
      expect: () => const [
        AuthState.loading(),
        AuthState.authenticated(testUser),
      ],
      verify: (_) {
        verify(
          () => authRepository.signInWithEmail(
            email: 'athlete@eidara.app',
            password: 'password123',
          ),
        ).called(1);
      },
    );

    blocTest<AuthCubit, AuthState>(
      'signInWithEmail emits [loading, failure] and clearError resets to initial',
      setUp: () {
        when(
          () => authRepository.signInWithEmail(
            email: 'athlete@eidara.app',
            password: 'wrong',
          ),
        ).thenAnswer(
          (_) async => const ErrorResult(
            AuthenticationFailure(message: 'Invalid credentials.'),
          ),
        );
      },
      build: () => AuthCubit.fromRepository(authRepository),
      act: (cubit) async {
        await cubit.signInWithEmail(
          email: 'athlete@eidara.app',
          password: 'wrong',
        );
        cubit.clearError();
      },
      expect: () => const [
        AuthState.loading(),
        AuthState.failure('Invalid credentials.'),
        AuthState.initial(),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'registerWithEmail trims fullName and email and emits [loading, authenticated]',
      setUp: () {
        when(
          () => authRepository.registerWithEmail(
            fullName: 'Alex Morgan',
            email: 'athlete@eidara.app',
            password: 'password123',
          ),
        ).thenAnswer(
          (_) async => const Success(
            AuthUser(
              uid: 'u1',
              email: 'athlete@eidara.app',
              displayName: 'Alex Morgan',
            ),
          ),
        );
      },
      build: () => AuthCubit.fromRepository(authRepository),
      act: (cubit) => cubit.registerWithEmail(
        fullName: '  Alex Morgan  ',
        email: '  athlete@eidara.app  ',
        password: 'password123',
      ),
      expect: () => const [
        AuthState.loading(),
        AuthState.authenticated(
          AuthUser(
            uid: 'u1',
            email: 'athlete@eidara.app',
            displayName: 'Alex Morgan',
          ),
        ),
      ],
      verify: (_) {
        verify(
          () => authRepository.registerWithEmail(
            fullName: 'Alex Morgan',
            email: 'athlete@eidara.app',
            password: 'password123',
          ),
        ).called(1);
      },
    );

    blocTest<AuthCubit, AuthState>(
      'signInWithGoogle emits [loading, authenticated]',
      setUp: () {
        when(() => authRepository.signInWithGoogle())
            .thenAnswer((_) async => const Success(testUser));
      },
      build: () => AuthCubit.fromRepository(authRepository),
      act: (cubit) => cubit.signInWithGoogle(),
      expect: () => const [
        AuthState.loading(),
        AuthState.authenticated(testUser),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'signInWithGoogle returns cleanly to initial when user cancels picker',
      setUp: () {
        when(() => authRepository.signInWithGoogle()).thenAnswer(
          (_) async => const ErrorResult(
            AuthenticationFailure(
              message: 'Google sign-in was cancelled.',
              code: 'canceled',
            ),
          ),
        );
      },
      build: () => AuthCubit.fromRepository(authRepository),
      act: (cubit) => cubit.signInWithGoogle(),
      expect: () => const [AuthState.loading(), AuthState.initial()],
    );

    blocTest<AuthCubit, AuthState>(
      'signInWithApple emits [loading, authenticated]',
      setUp: () {
        when(() => authRepository.signInWithApple())
            .thenAnswer((_) async => const Success(testUser));
      },
      build: () => AuthCubit.fromRepository(authRepository),
      act: (cubit) => cubit.signInWithApple(),
      expect: () => const [
        AuthState.loading(),
        AuthState.authenticated(testUser),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'signOut emits [loading, unauthenticated]',
      setUp: () {
        when(() => authRepository.signOut())
            .thenAnswer((_) async => const Success(null));
      },
      build: () => AuthCubit.fromRepository(authRepository),
      act: (cubit) => cubit.signOut(),
      expect: () => const [AuthState.loading(), AuthState.unauthenticated()],
    );

    test('ignores concurrent sign-in calls while already loading', () async {
      final completer = Completer<Result<AuthUser>>();
      when(() => authRepository.signInWithGoogle())
          .thenAnswer((_) => completer.future);

      final cubit = AuthCubit.fromRepository(authRepository);
      addTearDown(cubit.close);

      final first = cubit.signInWithGoogle();
      final second = cubit.signInWithGoogle();

      completer.complete(const Success(testUser));
      await Future.wait([first, second]);

      verify(() => authRepository.signInWithGoogle()).called(1);
    });
  });
}
