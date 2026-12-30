import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:eidara/src/modules/training_setup/domain/services/starter_exercise_catalog.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/exercise_catalog_picker_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Screen-scoped Cubit for `SCR-013b · Exercise Catalog Picker` (`UF-07`).
@injectable
class ExerciseCatalogPickerCubit extends Cubit<ExerciseCatalogPickerState> {
  ExerciseCatalogPickerCubit(this._catalog)
    : super(const ExerciseCatalogPickerState());

  final StarterExerciseCatalog _catalog;

  void initialize({required Iterable<String> existingExerciseIds}) {
    emit(
      state.copyWith(
        existingExerciseIds: Set.unmodifiable(existingExerciseIds),
        filteredExercises: _catalog.allExercises(),
      ),
    );
  }

  void setQuery(String query) {
    _applyFilters(query: query);
  }

  void selectCategory(CatalogMuscleCategory category) {
    _applyFilters(category: category);
  }

  void selectEquipment(ExerciseEquipment? equipment) {
    _applyFilters(equipment: equipment, clearEquipment: equipment == null);
  }

  void selectLevel(ExperienceLevel? level) {
    _applyFilters(level: level, clearLevel: level == null);
  }

  void selectMovementType(ExerciseMovementFilter type) {
    _applyFilters(movementType: type);
  }

  void resetFilters() {
    emit(
      state.copyWith(
        query: '',
        selectedCategory: CatalogMuscleCategory.all,
        selectedEquipment: null,
        selectedLevel: null,
        selectedMovementType: ExerciseMovementFilter.all,
        filteredExercises: _catalog.allExercises(),
      ),
    );
  }

  void toggleExerciseSelection(String exerciseId) {
    if (state.existingExerciseIds.contains(exerciseId)) return;
    final updated = Set<String>.from(state.selectedExerciseIds);
    if (!updated.add(exerciseId)) {
      updated.remove(exerciseId);
    }
    emit(state.copyWith(selectedExerciseIds: Set.unmodifiable(updated)));
  }

  List<ProgramExercisePreview> get selectedExercises {
    return _catalog
        .allExercises()
        .where((e) => state.selectedExerciseIds.contains(e.exerciseId))
        .toList();
  }

  void _applyFilters({
    String? query,
    CatalogMuscleCategory? category,
    ExerciseEquipment? equipment,
    bool clearEquipment = false,
    ExperienceLevel? level,
    bool clearLevel = false,
    ExerciseMovementFilter? movementType,
  }) {
    final nextQuery = query ?? state.query;
    final nextCategory = category ?? state.selectedCategory;
    final nextEquipment = clearEquipment
        ? null
        : (equipment ?? state.selectedEquipment);
    final nextLevel = clearLevel ? null : (level ?? state.selectedLevel);
    final nextMovementType = movementType ?? state.selectedMovementType;

    final filtered = _catalog.filter(
      query: nextQuery,
      category: nextCategory,
      equipment: nextEquipment,
      level: nextLevel,
      movementType: nextMovementType,
    );

    emit(
      state.copyWith(
        query: nextQuery,
        selectedCategory: nextCategory,
        selectedEquipment: nextEquipment,
        selectedLevel: nextLevel,
        selectedMovementType: nextMovementType,
        filteredExercises: filtered,
      ),
    );
  }
}
