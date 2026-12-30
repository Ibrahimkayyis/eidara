import 'package:eidara/src/core/error/app_failure.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_split.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/weekly_schedule_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockTrainingSetupRepository extends Mock
    implements TrainingSetupRepository;

void main() {
  late _MockTrainingSetupRepository repository;

  setUpAll(() {
    registerFallbackValue(WeeklySchedule.defaultSchedule());
  });

  setUp(() {
    repository = _MockTrainingSetupRepository();
  });

  group('WeeklyScheduleCubit', () {
    test('starts with 3 days/week on Mon, Wed, Fri', () {
      final cubit = WeeklyScheduleCubit.fromRepository(repository);
      addTearDown(cubit.close);

      expect(cubit.state.weeklyTarget, 3);
      expect(cubit.state.selectedDays, const [
        TrainingWeekday.monday,
        TrainingWeekday.wednesday,
        TrainingWeekday.friday,
      ]);
      expect(
        cubit.recommendedSplit.splitType,
        RecommendedSplitType.threeDayFullBody,
      );
    });

    test(
      'loadInitialContext restores goal, level, and saved schedule',
      () async {
        const savedSchedule = WeeklySchedule(
          weeklyTarget: 4,
          selectedDays: [
            TrainingWeekday.monday,
            TrainingWeekday.tuesday,
            TrainingWeekday.thursday,
            TrainingWeekday.friday,
          ],
        );
        when(() => repository.loadGoal())
            .thenAnswer((_) async => const Success(TrainingGoal.cutting));
        when(
          () => repository.loadLevel(),
        ).thenAnswer((_) async => const Success(ExperienceLevel.intermediate));
        when(() => repository.loadWeeklySchedule())
            .thenAnswer((_) async => const Success(savedSchedule));

        final cubit = WeeklyScheduleCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await cubit.loadInitialContext();

        expect(cubit.state.goal, TrainingGoal.cutting);
        expect(cubit.state.level, ExperienceLevel.intermediate);
        expect(cubit.state.weeklyTarget, 4);
        expect(cubit.state.selectedDays, savedSchedule.selectedDays);
        expect(
          cubit.recommendedSplit.splitType,
          RecommendedSplitType.fourDayUpperLower,
        );
      },
    );

    test('selectPreset updates target and default days', () {
      final cubit = WeeklyScheduleCubit.fromRepository(repository);
      addTearDown(cubit.close);

      cubit.selectPreset(5);
      expect(cubit.state.weeklyTarget, 5);
      expect(cubit.state.selectedDays.length, 5);
      expect(
        cubit.recommendedSplit.splitType,
        RecommendedSplitType.fiveDayUpperLowerPpl,
      );

      cubit.selectPreset(2);
      expect(cubit.state.weeklyTarget, 2);
      expect(cubit.state.selectedDays, const [
        TrainingWeekday.monday,
        TrainingWeekday.thursday,
      ]);
    });

    test('incrementTarget and decrementTarget stay within 1..7 bounds', () {
      final cubit = WeeklyScheduleCubit.fromRepository(repository);
      addTearDown(cubit.close);

      for (var i = 0; i < 10; i++) {
        cubit.incrementTarget();
      }
      expect(cubit.state.weeklyTarget, 7);
      expect(cubit.state.selectedDays.length, 7);

      for (var i = 0; i < 10; i++) {
        cubit.decrementTarget();
      }
      expect(cubit.state.weeklyTarget, 1);
      expect(cubit.state.selectedDays, const [TrainingWeekday.monday]);
    });

    test('toggleDay syncs weeklyTarget and never allows 0 selected days', () {
      final cubit = WeeklyScheduleCubit.fromRepository(repository);
      addTearDown(cubit.close);

      cubit.toggleDay(TrainingWeekday.tuesday);
      expect(cubit.state.weeklyTarget, 4);
      expect(cubit.state.selectedDays, const [
        TrainingWeekday.monday,
        TrainingWeekday.tuesday,
        TrainingWeekday.wednesday,
        TrainingWeekday.friday,
      ]);

      cubit
        ..selectPreset(1)
        ..toggleDay(TrainingWeekday.monday);
      expect(cubit.state.weeklyTarget, 1);
      expect(cubit.state.selectedDays, const [TrainingWeekday.monday]);
    });

    test(
      'submit saves schedule and sets isCompleted, then resets flag',
      () async {
        when(() => repository.saveWeeklySchedule(any()))
            .thenAnswer((_) async => const Success(null));

        final cubit = WeeklyScheduleCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await cubit.submit();

        expect(cubit.state.isSubmitting, isFalse);
        expect(cubit.state.isCompleted, isTrue);
        verify(
          () => repository.saveWeeklySchedule(WeeklySchedule.defaultSchedule()),
        ).called(1);

        cubit.resetNavigationFlags();
        expect(cubit.state.isCompleted, isFalse);
      },
    );

    test('submit surfaces errorMessage when repository fails', () async {
      when(() => repository.saveWeeklySchedule(any())).thenAnswer(
        (_) async =>
            const ErrorResult(LocalStorageFailure(message: 'Disk full')),
      );

      final cubit = WeeklyScheduleCubit.fromRepository(repository);
      addTearDown(cubit.close);

      await cubit.submit();

      expect(cubit.state.isSubmitting, isFalse);
      expect(cubit.state.isCompleted, isFalse);
      expect(cubit.state.errorMessage, 'Disk full');
    });

    test('skip persists skip flag and sets isSkipped', () async {
      when(() => repository.skipSetup())
          .thenAnswer((_) async => const Success(null));

      final cubit = WeeklyScheduleCubit.fromRepository(repository);
      addTearDown(cubit.close);

      await cubit.skip();

      expect(cubit.state.isSubmitting, isFalse);
      expect(cubit.state.isSkipped, isTrue);
      verify(() => repository.skipSetup()).called(1);

      cubit.resetNavigationFlags();
      expect(cubit.state.isSkipped, isFalse);
    });

    test('skip surfaces errorMessage when repository fails', () async {
      when(() => repository.skipSetup()).thenAnswer(
        (_) async =>
            const ErrorResult(LocalStorageFailure(message: 'Write failed')),
      );

      final cubit = WeeklyScheduleCubit.fromRepository(repository);
      addTearDown(cubit.close);

      await cubit.skip();

      expect(cubit.state.isSubmitting, isFalse);
      expect(cubit.state.isSkipped, isFalse);
      expect(cubit.state.errorMessage, 'Write failed');
    });
  });
}
