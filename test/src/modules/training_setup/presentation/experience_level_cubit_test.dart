import 'dart:async';

import 'package:eidara/src/core/error/app_failure.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/experience_level_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockTrainingSetupRepository extends Mock
    implements TrainingSetupRepository;

void main() {
  late _MockTrainingSetupRepository repository;

  setUpAll(() {
    registerFallbackValue(ExperienceLevel.beginner);
  });

  setUp(() {
    repository = _MockTrainingSetupRepository();
  });

  group('ExperienceLevelCubit', () {
    test(
      'starts with no selected level and ignores submit when unselected',
      () async {
        final cubit = ExperienceLevelCubit.fromRepository(repository);
        addTearDown(cubit.close);

        expect(cubit.state.selectedLevel, isNull);
        expect(cubit.state.isSubmitting, isFalse);

        await cubit.submit();
        verifyNever(() => repository.saveLevel(any()));
        expect(cubit.state.isCompleted, isFalse);
      },
    );

    test('selectLevel updates selected level and submit persists it', () async {
      when(() => repository.saveLevel(ExperienceLevel.intermediate))
          .thenAnswer((_) async => const Success(null));

      final cubit = ExperienceLevelCubit.fromRepository(repository);
      addTearDown(cubit.close);

      cubit
        ..selectLevel(ExperienceLevel.beginner)
        ..selectLevel(ExperienceLevel.intermediate);

      expect(cubit.state.selectedLevel, ExperienceLevel.intermediate);

      await cubit.submit();

      expect(cubit.state.isCompleted, isTrue);
      expect(cubit.state.isSubmitting, isFalse);
      verify(() => repository.saveLevel(ExperienceLevel.intermediate))
          .called(1);

      cubit.resetNavigationFlags();
      expect(cubit.state.isCompleted, isFalse);
    });

    test('emits errorMessage when saveLevel fails', () async {
      when(() => repository.saveLevel(ExperienceLevel.advanced)).thenAnswer(
        (_) async => const ErrorResult(
          LocalStorageFailure(message: 'Failed to save level.'),
        ),
      );

      final cubit = ExperienceLevelCubit.fromRepository(repository);
      addTearDown(cubit.close);

      cubit.selectLevel(ExperienceLevel.advanced);
      await cubit.submit();

      expect(cubit.state.isCompleted, isFalse);
      expect(cubit.state.isSubmitting, isFalse);
      expect(cubit.state.errorMessage, 'Failed to save level.');
    });

    test('skip calls skipSetup and emits isSkipped', () async {
      when(() => repository.skipSetup())
          .thenAnswer((_) async => const Success(null));

      final cubit = ExperienceLevelCubit.fromRepository(repository);
      addTearDown(cubit.close);

      await cubit.skip();

      expect(cubit.state.isSkipped, isTrue);
      verify(() => repository.skipSetup()).called(1);

      cubit.resetNavigationFlags();
      expect(cubit.state.isSkipped, isFalse);
    });

    test('ignores concurrent submit calls while already submitting', () async {
      final completer = Completer<Result<void>>();
      when(() => repository.saveLevel(ExperienceLevel.beginner))
          .thenAnswer((_) => completer.future);

      final cubit = ExperienceLevelCubit.fromRepository(repository);
      addTearDown(cubit.close);

      cubit.selectLevel(ExperienceLevel.beginner);
      final first = cubit.submit();
      final second = cubit.submit();

      completer.complete(const Success(null));
      await Future.wait([first, second]);

      verify(() => repository.saveLevel(ExperienceLevel.beginner)).called(1);
    });
  });
}
