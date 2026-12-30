import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/custom_program_draft.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/program_builder_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockTrainingSetupRepository extends Mock
    implements TrainingSetupRepository;

void main() {
  late _MockTrainingSetupRepository repository;

  setUpAll(() {
    registerFallbackValue(
      const CustomProgramDraft(id: 'fallback', name: 'Fallback', sessions: []),
    );
  });

  setUp(() {
    repository = _MockTrainingSetupRepository();
  });

  group('ProgramBuilderCubit', () {
    test('starts with 3-day default copy and supports session switching', () {
      final cubit = ProgramBuilderCubit.fromRepository(repository);
      addTearDown(cubit.close);

      expect(cubit.state.draft.sessions.length, 3);
      expect(cubit.state.selectedSessionIndex, 0);

      cubit.selectSession(2);
      expect(cubit.state.selectedSessionIndex, 2);
      expect(cubit.activeSession.sessionLetter, 'C');
    });

    test('loadInitialProgram respects initialSessionIndex', () async {
      when(() => repository.loadGoal())
          .thenAnswer((_) async => const Success(null));
      when(() => repository.loadLevel())
          .thenAnswer((_) async => const Success(null));
      when(() => repository.loadWeeklySchedule())
          .thenAnswer((_) async => const Success(null));

      final cubit = ProgramBuilderCubit.fromRepository(repository);
      addTearDown(cubit.close);

      await cubit.loadInitialProgram(
        titleBuilder: (_) => 'Full Body Foundation (Copy)',
        initialSessionIndex: 1,
      );

      expect(cubit.state.selectedSessionIndex, 1);
      expect(cubit.state.draft.name, 'Full Body Foundation (Copy)');
    });

    test('addDay, renameActiveSession, duplicateActiveSession, removeCurrentSession work', () {
      final cubit = ProgramBuilderCubit.fromRepository(repository);
      addTearDown(cubit.close);

      cubit.renameActiveSession(
        title: 'Custom Squat Day',
        weekday: TrainingWeekday.tuesday,
      );
      expect(cubit.activeSession.customTitle, 'Custom Squat Day');
      expect(cubit.activeSession.weekday, TrainingWeekday.tuesday);

      cubit.duplicateActiveSession();
      expect(cubit.state.draft.sessions.length, 4);
      expect(cubit.state.selectedSessionIndex, 3);
      expect(cubit.activeSession.sessionLetter, 'D');
      expect(cubit.activeSession.customTitle, 'Custom Squat Day');
      expect(cubit.activeSession.exercises.length, 5);

      cubit.removeCurrentSession();
      expect(cubit.state.draft.sessions.length, 3);
      expect(cubit.state.selectedSessionIndex, 2);

      cubit.addDay();
      expect(cubit.state.draft.sessions.length, 4);
      expect(cubit.activeSession.exercises, isEmpty);
    });

    test('reorder, update, recalculate loads, remove, and multi-add from catalog work', () {
      final cubit = ProgramBuilderCubit.fromRepository(repository);
      addTearDown(cubit.close);

      final initialFirst = cubit.activeSession.exercises[0].name;
      final initialSecond = cubit.activeSession.exercises[1].name;

      cubit.reorderExercise(0, 1);
      expect(cubit.activeSession.exercises[0].name, initialSecond);
      expect(cubit.activeSession.exercises[1].name, initialFirst);

      cubit.updateExercise(
        0,
        sets: 4,
        repRange: '6–8',
        loadKg: 50,
        restSeconds: 120,
      );
      expect(cubit.activeSession.exercises[0].sets, 4);
      expect(cubit.activeSession.exercises[0].repRange, '6–8');
      expect(cubit.activeSession.exercises[0].loadKg, 50);
      expect(cubit.activeSession.exercises[0].isEstimatedLoad, isFalse);
      expect(cubit.activeSession.exercises[0].restSeconds, 120);

      cubit.recalculateEstimatedLoads();
      expect(cubit.activeSession.exercises[0].loadKg, 35);
      expect(cubit.activeSession.exercises[0].isEstimatedLoad, isTrue);

      cubit.removeExercise(4);
      expect(cubit.activeSession.exercises.length, 4);

      const added = [
        ProgramExercisePreview(
          exerciseId: 'db_curl',
          name: 'DB Curl',
          sets: 3,
          repRange: '12–15',
          restSeconds: 60,
          muscleGroup: ExerciseMuscleGroup.biceps,
          equipment: ExerciseEquipment.dumbbell,
          isCompound: false,
        ),
        ProgramExercisePreview(
          exerciseId: 'cable_chest_fly',
          name: 'Cable Chest Fly',
          sets: 3,
          repRange: '12–15',
          restSeconds: 60,
          muscleGroup: ExerciseMuscleGroup.chest,
          equipment: ExerciseEquipment.cable,
          isCompound: false,
        ),
      ];
      cubit.addExercisesFromCatalog(added);
      expect(cubit.activeSession.exercises.length, 6);
      expect(cubit.activeSession.exercises.last.name, 'Cable Chest Fly');
    });

    test('saveAndActivate validates empty name and empty session', () async {
      final cubit = ProgramBuilderCubit.fromRepository(repository);
      addTearDown(cubit.close);

      cubit.updateProgramName('   ');
      await cubit.saveAndActivate();
      expect(cubit.state.isSaved, isFalse);
      expect(cubit.state.errorMessage, 'empty_program_name');

      cubit
        ..updateProgramName('My Plan')
        ..addDay();
      await cubit.saveAndActivate();
      expect(cubit.state.isSaved, isFalse);
      expect(cubit.state.errorMessage, 'empty_session');
    });

    test('saveAndActivate persists valid draft and sets isSaved', () async {
      when(() => repository.saveCustomProgram(any()))
          .thenAnswer((_) async => const Success(null));

      final cubit = ProgramBuilderCubit.fromRepository(repository);
      addTearDown(cubit.close);

      await cubit.saveAndActivate();

      expect(cubit.state.isSubmitting, isFalse);
      expect(cubit.state.isSaved, isTrue);
      verify(() => repository.saveCustomProgram(cubit.state.draft)).called(1);

      cubit.resetNavigationFlags();
      expect(cubit.state.isSaved, isFalse);
    });
  });
}
