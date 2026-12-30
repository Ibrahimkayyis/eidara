import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:eidara/src/modules/training_setup/domain/services/starter_exercise_catalog.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/exercise_catalog_picker_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ExerciseCatalogPickerCubit', () {
    test('initializes catalog and existing session exercise IDs', () {
      final cubit = ExerciseCatalogPickerCubit(const StarterExerciseCatalog());
      addTearDown(cubit.close);

      cubit.initialize(existingExerciseIds: const ['flat_barbell_bench_press']);

      expect(cubit.state.filteredExercises.length, greaterThanOrEqualTo(20));
      expect(
        cubit.state.existingExerciseIds,
        contains('flat_barbell_bench_press'),
      );
    });

    test('filters by synonym query (RDL -> Romanian Deadlift)', () {
      final cubit = ExerciseCatalogPickerCubit(const StarterExerciseCatalog());
      addTearDown(cubit.close);

      cubit
        ..initialize(existingExerciseIds: const [])
        ..setQuery('rdl');

      expect(
        cubit.state.filteredExercises.map((e) => e.exerciseId),
        contains('romanian_deadlift'),
      );
    });

    test('filters by category, equipment, level, and movement type', () {
      final cubit = ExerciseCatalogPickerCubit(const StarterExerciseCatalog());
      addTearDown(cubit.close);

      cubit
        ..initialize(existingExerciseIds: const [])
        ..selectCategory(CatalogMuscleCategory.chest);
      expect(cubit.state.filteredExercises.length, 5);

      cubit.selectMovementType(ExerciseMovementFilter.isolation);
      expect(
        cubit.state.filteredExercises.map((e) => e.exerciseId).toList(),
        const ['cable_chest_fly'],
      );

      cubit
        ..resetFilters()
        ..selectEquipment(ExerciseEquipment.bodyweight)
        ..selectLevel(ExperienceLevel.intermediate);
      expect(
        cubit.state.filteredExercises.map((e) => e.exerciseId),
        containsAll(const ['weighted_dip', 'pull_up']),
      );
    });

    test('toggleExerciseSelection ignores existing session exercises', () {
      final cubit = ExerciseCatalogPickerCubit(const StarterExerciseCatalog());
      addTearDown(cubit.close);

      cubit
        ..initialize(existingExerciseIds: const ['flat_barbell_bench_press'])
        ..toggleExerciseSelection('flat_barbell_bench_press')
        ..toggleExerciseSelection('incline_dumbbell_press')
        ..toggleExerciseSelection('cable_chest_fly');

      expect(cubit.state.selectedExerciseIds, const {
        'incline_dumbbell_press',
        'cable_chest_fly',
      });
      expect(cubit.selectedExercises.length, 2);

      cubit.toggleExerciseSelection('incline_dumbbell_press');
      expect(cubit.state.selectedExerciseIds, const {'cable_chest_fly'});
    });
  });
}
