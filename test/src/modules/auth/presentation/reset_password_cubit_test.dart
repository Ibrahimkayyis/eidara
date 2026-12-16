import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:eidara/src/core/error/app_failure.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/reset_password_cubit.dart';
import 'package:eidara/src/modules/auth/presentation/cubit/reset_password_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository;

void main() {
  late _MockAuthRepository authRepository;

  setUp(() {
    authRepository = _MockAuthRepository();
  });

  group('ResetPasswordCubit', () {
    blocTest<ResetPasswordCubit, ResetPasswordState>(
      'sendResetLink trims email, emits sent state, and ticks cooldown to 0',
      setUp: () {
        when(
          () => authRepository.sendPasswordResetEmail(
            email: 'athlete@eidara.app',
          ),
        ).thenAnswer((_) async => const Success(null));
      },
      build: () => ResetPasswordCubit.fromRepository(
        authRepository,
        initialCooldownSeconds: 2,
        tickInterval: const Duration(milliseconds: 10),
      ),
      act: (cubit) => cubit.sendResetLink('  athlete@eidara.app  '),
      wait: const Duration(milliseconds: 60),
      expect: () => const [
        ResetPasswordState(isLoading: true),
        ResetPasswordState(
          isSent: true,
          cooldownSeconds: 2,
          sentEmail: 'athlete@eidara.app',
        ),
        ResetPasswordState(
          isSent: true,
          cooldownSeconds: 1,
          sentEmail: 'athlete@eidara.app',
        ),
        ResetPasswordState(isSent: true, sentEmail: 'athlete@eidara.app'),
      ],
      verify: (_) {
        verify(
          () => authRepository.sendPasswordResetEmail(
            email: 'athlete@eidara.app',
          ),
        ).called(1);
      },
    );

    test(
      'resendResetLink is ignored during cooldown and restarts cooldown once 0',
      () async {
        when(
          () => authRepository.sendPasswordResetEmail(
            email: 'athlete@eidara.app',
          ),
        ).thenAnswer((_) async => const Success(null));

        final cubit = ResetPasswordCubit.fromRepository(
          authRepository,
          initialCooldownSeconds: 2,
          tickInterval: const Duration(milliseconds: 15),
        );
        addTearDown(cubit.close);

        await cubit.sendResetLink('athlete@eidara.app');
        expect(cubit.state.isSent, isTrue);
        expect(cubit.state.cooldownSeconds, 2);

        // Ignored while cooldown is still active
        await cubit.resendResetLink();
        verify(
          () => authRepository.sendPasswordResetEmail(
            email: 'athlete@eidara.app',
          ),
        ).called(1);

        // Wait until cooldown reaches 0
        await Future<void>.delayed(const Duration(milliseconds: 80));
        expect(cubit.state.cooldownSeconds, 0);

        // Allowed once cooldown reaches 0
        await cubit.resendResetLink();
        expect(cubit.state.cooldownSeconds, 2);
        verify(
          () => authRepository.sendPasswordResetEmail(
            email: 'athlete@eidara.app',
          ),
        ).called(1);
      },
    );

    blocTest<ResetPasswordCubit, ResetPasswordState>(
      'sendResetLink emits errorMessage on failure and clearError resets it',
      setUp: () {
        when(
          () => authRepository.sendPasswordResetEmail(
            email: 'athlete@eidara.app',
          ),
        ).thenAnswer(
          (_) async => const ErrorResult(
            AuthenticationFailure(message: 'No internet connection.'),
          ),
        );
      },
      build: () => ResetPasswordCubit.fromRepository(authRepository),
      act: (cubit) async {
        await cubit.sendResetLink('athlete@eidara.app');
        cubit.clearError();
      },
      expect: () => const [
        ResetPasswordState(isLoading: true),
        ResetPasswordState(errorMessage: 'No internet connection.'),
        ResetPasswordState(),
      ],
    );

    test('ignores concurrent sendResetLink calls while loading', () async {
      final completer = Completer<Result<void>>();
      when(
        () =>
            authRepository.sendPasswordResetEmail(email: 'athlete@eidara.app'),
      ).thenAnswer((_) => completer.future);

      final cubit = ResetPasswordCubit.fromRepository(authRepository);
      addTearDown(cubit.close);

      final first = cubit.sendResetLink('athlete@eidara.app');
      final second = cubit.sendResetLink('athlete@eidara.app');

      completer.complete(const Success(null));
      await Future.wait([first, second]);

      verify(
        () =>
            authRepository.sendPasswordResetEmail(email: 'athlete@eidara.app'),
      ).called(1);
    });
  });
}
