import 'dart:async';

import 'package:eidara/src/core/error/app_failure.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/training_goal_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockTrainingSetupRepository extends Mock
    implements TrainingSetupRepository;

void main() {
  late _MockTrainingSetupRepository repository;

  setUpAll(() {
    registerFallbackValue(TrainingGoal.bulking);
  });

  setUp(() {
    repository = _MockTrainingSetupRepository();
  });

  group('TrainingGoalCubit', () {
    test(
      'starts with no selected goal and ignores submit when unselected',
      () async {
        final cubit = TrainingGoalCubit.fromRepository(repository);
        addTearDown(cubit.close);

        expect(cubit.state.selectedGoal, isNull);
        expect(cubit.state.isSubmitting, isFalse);

        await cubit.submit();
        verifyNever(() => repository.saveGoal(any()));
        expect(cubit.state.isCompleted, isFalse);
      },
    );

    test('selectGoal updates selected goal and submit persists it', () async {
      when(() => repository.saveGoal(TrainingGoal.cutting))
          .thenAnswer((_) async => const Success(null));

      final cubit = TrainingGoalCubit.fromRepository(repository);
      addTearDown(cubit.close);

      cubit
        ..selectGoal(TrainingGoal.bulking)
        ..selectGoal(TrainingGoal.cutting);

      expect(cubit.state.selectedGoal, TrainingGoal.cutting);

      await cubit.submit();

      expect(cubit.state.isCompleted, isTrue);
      expect(cubit.state.isSubmitting, isFalse);
      verify(() => repository.saveGoal(TrainingGoal.cutting)).called(1);

      cubit.resetNavigationFlags();
      expect(cubit.state.isCompleted, isFalse);
    });

    test('emits errorMessage when saveGoal fails', () async {
      when(() => repository.saveGoal(TrainingGoal.custom)).thenAnswer(
        (_) async => const ErrorResult(
          LocalStorageFailure(message: 'Failed to save goal.'),
        ),
      );

      final cubit = TrainingGoalCubit.fromRepository(repository);
      addTearDown(cubit.close);

      cubit.selectGoal(TrainingGoal.custom);
      await cubit.submit();

      expect(cubit.state.isCompleted, isFalse);
      expect(cubit.state.isSubmitting, isFalse);
      expect(cubit.state.errorMessage, 'Failed to save goal.');
    });

    test('skip calls skipSetup and emits isSkipped', () async {
      when(() => repository.skipSetup())
          .thenAnswer((_) async => const Success(null));

      final cubit = TrainingGoalCubit.fromRepository(repository);
      addTearDown(cubit.close);

      await cubit.skip();

      expect(cubit.state.isSkipped, isTrue);
      verify(() => repository.skipSetup()).called(1);

      cubit.resetNavigationFlags();
      expect(cubit.state.isSkipped, isFalse);
    });

    test('ignores concurrent submit calls while already submitting', () async {
      final completer = Completer<Result<void>>();
      when(() => repository.saveGoal(TrainingGoal.bulking))
          .thenAnswer((_) => completer.future);

      final cubit = TrainingGoalCubit.fromRepository(repository);
      addTearDown(cubit.close);

      cubit.selectGoal(TrainingGoal.bulking);
      final first = cubit.submit();
      final second = cubit.submit();

      completer.complete(const Success(null));
      await Future.wait([first, second]);

      verify(() => repository.saveGoal(TrainingGoal.bulking)).called(1);
    });
  });
}
