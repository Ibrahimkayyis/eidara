import 'package:eidara/src/core/error/app_failure.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/custom_program_draft.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/welcome_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockTrainingSetupRepository extends Mock
    implements TrainingSetupRepository;

void main() {
  late _MockTrainingSetupRepository repository;

  setUp(() {
    repository = _MockTrainingSetupRepository();
  });

  group('WelcomeCubit', () {
    test(
      'loads goal and weekly schedule target when no custom program exists',
      () async {
        when(() => repository.loadGoal())
            .thenAnswer((_) async => const Success(TrainingGoal.bulking));
        when(() => repository.loadCustomProgram())
            .thenAnswer((_) async => const Success(null));
        when(() => repository.loadWeeklySchedule()).thenAnswer(
          (_) async => const Success(
            WeeklySchedule(
              weeklyTarget: 4,
              selectedDays: [
                TrainingWeekday.monday,
                TrainingWeekday.tuesday,
                TrainingWeekday.thursday,
                TrainingWeekday.friday,
              ],
            ),
          ),
        );

        final cubit = WelcomeCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await cubit.loadSummary();

        expect(cubit.state.isLoading, isFalse);
        expect(cubit.state.goal, TrainingGoal.bulking);
        expect(cubit.state.weeklyTarget, 4);
      },
    );

    test(
      'prefers saved custom program session count over weekly schedule target',
      () async {
        const customDraft = CustomProgramDraft(
          id: 'custom-1',
          name: 'My Split',
          sessions: [
            EditableProgramSession(
              sessionLetter: 'A',
              weekday: TrainingWeekday.monday,
              focusKey: SessionFocusKey.pushFocus,
              exercises: [],
            ),
            EditableProgramSession(
              sessionLetter: 'B',
              weekday: TrainingWeekday.tuesday,
              focusKey: SessionFocusKey.pullFocus,
              exercises: [],
            ),
            EditableProgramSession(
              sessionLetter: 'C',
              weekday: TrainingWeekday.wednesday,
              focusKey: SessionFocusKey.legsFocus,
              exercises: [],
            ),
            EditableProgramSession(
              sessionLetter: 'D',
              weekday: TrainingWeekday.friday,
              focusKey: SessionFocusKey.upperHypertrophy,
              exercises: [],
            ),
            EditableProgramSession(
              sessionLetter: 'E',
              weekday: TrainingWeekday.saturday,
              focusKey: SessionFocusKey.lowerHypertrophy,
              exercises: [],
            ),
          ],
        );

        when(() => repository.loadGoal())
            .thenAnswer((_) async => const Success(TrainingGoal.custom));
        when(() => repository.loadCustomProgram())
            .thenAnswer((_) async => const Success(customDraft));

        final cubit = WelcomeCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await cubit.loadSummary();

        expect(cubit.state.isLoading, isFalse);
        expect(cubit.state.goal, TrainingGoal.custom);
        expect(cubit.state.weeklyTarget, 5);
        verifyNever(() => repository.loadWeeklySchedule());
      },
    );

    test(
      'falls back gracefully to flexible goal and default target on error',
      () async {
        when(() => repository.loadGoal()).thenAnswer(
          (_) async =>
              const ErrorResult(LocalStorageFailure(message: 'Failed to read')),
        );

        final cubit = WelcomeCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await cubit.loadSummary();

        expect(cubit.state.isLoading, isFalse);
        expect(cubit.state.goal, isNull);
        expect(cubit.state.weeklyTarget, WeeklySchedule.defaultDays);
      },
    );
  });
}
