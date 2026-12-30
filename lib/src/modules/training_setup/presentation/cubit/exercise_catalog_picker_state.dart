import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:eidara/src/modules/training_setup/domain/services/starter_exercise_catalog.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'exercise_catalog_picker_state.freezed.dart';

@freezed
abstract class ExerciseCatalogPickerState with _$ExerciseCatalogPickerState {
  const factory ExerciseCatalogPickerState({
    @Default('') String query,
    @Default(CatalogMuscleCategory.all) CatalogMuscleCategory selectedCategory,
    ExerciseEquipment? selectedEquipment,
    ExperienceLevel? selectedLevel,
    @Default(ExerciseMovementFilter.all)
    ExerciseMovementFilter selectedMovementType,
    @Default(<String>{}) Set<String> existingExerciseIds,
    @Default(<String>{}) Set<String> selectedExerciseIds,
    @Default(<ProgramExercisePreview>[])
    List<ProgramExercisePreview> filteredExercises,
  }) = _ExerciseCatalogPickerState;
}
