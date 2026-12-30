import 'package:eidara/src/core/error/app_failure.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/program_preview_cubit.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/program_preview_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockTrainingSetupRepository extends Mock
    implements TrainingSetupRepository;

void main() {
  late _MockTrainingSetupRepository repository;

  setUp(() {
    repository = _MockTrainingSetupRepository();
  });

  group('ProgramPreviewCubit', () {
    test('starts with deterministic 3-day beginner bulking program', () {
      final cubit = ProgramPreviewCubit.fromRepository(repository);
      addTearDown(cubit.close);

      expect(cubit.state.program.templateId, 'bulking_beginner_3d');
      expect(cubit.state.customizeSessionIndex, 0);
      expect(cubit.state.outcome, isNull);
    });

    test('loadPreview regenerates program from saved snapshot', () async {
      final schedule = WeeklySchedule(
        weeklyTarget: 4,
        selectedDays: WeeklySchedule.defaultDaysForCount(4),
      );
      when(() => repository.loadGoal())
          .thenAnswer((_) async => const Success(TrainingGoal.cutting));
      when(() => repository.loadLevel())
          .thenAnswer((_) async => const Success(ExperienceLevel.intermediate));
      when(() => repository.loadWeeklySchedule())
          .thenAnswer((_) async => Success(schedule));

      final cubit = ProgramPreviewCubit.fromRepository(repository);
      addTearDown(cubit.close);

      await cubit.loadPreview();

      expect(cubit.state.program.templateId, 'cutting_intermediate_4d');
      expect(cubit.state.program.titleKey, ProgramTitleKey.upperLowerCut);
      expect(cubit.state.program.sessions.length, 4);
    });

    test(
      'startProgram saves completion with customizeRequested=false',
      () async {
        when(
          () => repository.completeSetup(
            programTemplateId: 'bulking_beginner_3d',
            customizeRequested: false,
          ),
        ).thenAnswer((_) async => const Success(null));

        final cubit = ProgramPreviewCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await cubit.startProgram();

        expect(cubit.state.isSubmitting, isFalse);
        expect(cubit.state.outcome, ProgramPreviewOutcome.started);

        cubit.resetNavigationFlags();
        expect(cubit.state.outcome, isNull);
      },
    );

    test(
      'customizePlan stores requested sessionIndex and outcome=customize',
      () async {
        when(
          () => repository.completeSetup(
            programTemplateId: 'bulking_beginner_3d',
            customizeRequested: true,
          ),
        ).thenAnswer((_) async => const Success(null));

        final cubit = ProgramPreviewCubit.fromRepository(repository);
        addTearDown(cubit.close);

        await cubit.customizePlan(sessionIndex: 1);

        expect(cubit.state.isSubmitting, isFalse);
        expect(cubit.state.customizeSessionIndex, 1);
        expect(cubit.state.outcome, ProgramPreviewOutcome.customize);
      },
    );

    test('skip persists skip flag and emits skipped outcome', () async {
      when(() => repository.skipSetup())
          .thenAnswer((_) async => const Success(null));

      final cubit = ProgramPreviewCubit.fromRepository(repository);
      addTearDown(cubit.close);

      await cubit.skip();

      expect(cubit.state.isSubmitting, isFalse);
      expect(cubit.state.outcome, ProgramPreviewOutcome.skipped);
    });

    test('surfaces errorMessage when repository fails', () async {
      when(
        () => repository.completeSetup(
          programTemplateId: any(named: 'programTemplateId'),
          customizeRequested: any(named: 'customizeRequested'),
        ),
      ).thenAnswer(
        (_) async =>
            const ErrorResult(LocalStorageFailure(message: 'Storage error')),
      );

      final cubit = ProgramPreviewCubit.fromRepository(repository);
      addTearDown(cubit.close);

      await cubit.startProgram();

      expect(cubit.state.isSubmitting, isFalse);
      expect(cubit.state.outcome, isNull);
      expect(cubit.state.errorMessage, 'Storage error');
    });
  });
}
