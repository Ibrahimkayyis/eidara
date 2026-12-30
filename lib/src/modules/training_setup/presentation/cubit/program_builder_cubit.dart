import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/custom_program_draft.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_setup_snapshot.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/domain/services/recommended_program_generator.dart';
import 'package:eidara/src/modules/training_setup/domain/services/starter_exercise_catalog.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/load_training_setup_snapshot.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/save_custom_program.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/program_builder_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Screen-scoped Cubit for `SCR-013 · Program Builder` (`F6`, `F7`, `UF-06`).
@injectable
class ProgramBuilderCubit extends Cubit<ProgramBuilderState> {
  ProgramBuilderCubit(
    this._loadSnapshot,
    this._saveCustomProgram,
    this._generator,
    this._catalog,
  ) : super(
        ProgramBuilderState(
          draft: CustomProgramDraft.fromRecommended(
            _generator.generate(const TrainingSetupSnapshot()),
            name: 'Full Body Foundation (Copy)',
          ),
        ),
      );

  factory ProgramBuilderCubit.fromRepository(
    TrainingSetupRepository repository,
  ) {
    return ProgramBuilderCubit(
      LoadTrainingSetupSnapshot(repository),
      SaveCustomProgram(repository),
      const RecommendedProgramGenerator(),
      const StarterExerciseCatalog(),
    );
  }

  final LoadTrainingSetupSnapshot _loadSnapshot;
  final SaveCustomProgram _saveCustomProgram;
  final RecommendedProgramGenerator _generator;
  final StarterExerciseCatalog _catalog;

  TrainingSetupSnapshot _latestSnapshot = const TrainingSetupSnapshot();
  int _uidCounter = 0;

  EditableProgramSession get activeSession =>
      state.draft.sessions[state.selectedSessionIndex.clamp(
        0,
        state.draft.sessions.length - 1,
      )];

  Future<void> loadInitialProgram({
    required String Function(ProgramTitleKey) titleBuilder,
    int initialSessionIndex = 0,
  }) async {
    final result = await _loadSnapshot(const NoParams());
    if (isClosed) return;

    result.when(
      success: (snapshot) {
        _latestSnapshot = snapshot;
        final program = _generator.generate(snapshot);
        final draft = CustomProgramDraft.fromRecommended(
          program,
          name: titleBuilder(program.titleKey),
        );
        final clampedIndex = initialSessionIndex.clamp(
          0,
          draft.sessions.length - 1,
        );
        emit(
          state.copyWith(
            draft: draft,
            selectedSessionIndex: clampedIndex,
            errorMessage: null,
          ),
        );
      },
      error: (_) {
        final program = _generator.generate(const TrainingSetupSnapshot());
        final draft = CustomProgramDraft.fromRecommended(
          program,
          name: titleBuilder(program.titleKey),
        );
        final clampedIndex = initialSessionIndex.clamp(
          0,
          draft.sessions.length - 1,
        );
        emit(state.copyWith(draft: draft, selectedSessionIndex: clampedIndex));
      },
    );
  }

  void selectSession(int index) {
    if (index < 0 || index >= state.draft.sessions.length) return;
    emit(state.copyWith(selectedSessionIndex: index, errorMessage: null));
  }

  void toggleEditingName([bool? editing]) {
    emit(state.copyWith(isEditingName: editing ?? !state.isEditingName));
  }

  void updateProgramName(String name) {
    emit(
      state.copyWith(
        draft: state.draft.copyWith(name: name),
        errorMessage: null,
      ),
    );
  }

  void addDay() {
    if (state.draft.sessions.length >= WeeklySchedule.maxDays) return;
    final usedDays = state.draft.sessions.map((s) => s.weekday).toSet();
    final nextDay = TrainingWeekday.values.firstWhere(
      (d) => !usedDays.contains(d),
      orElse: () => TrainingWeekday.sunday,
    );
    final letter = String.fromCharCode(
      'A'.codeUnitAt(0) + state.draft.sessions.length,
    );
    final updatedSessions =
        List<EditableProgramSession>.from(state.draft.sessions)..add(
          EditableProgramSession(
            sessionLetter: letter,
            weekday: nextDay,
            focusKey: SessionFocusKey.fullBodySquatPush,
            exercises: const [],
          ),
        );

    emit(
      state.copyWith(
        draft: state.draft.copyWith(
          sessions: List.unmodifiable(updatedSessions),
        ),
        selectedSessionIndex: updatedSessions.length - 1,
        errorMessage: null,
      ),
    );
  }

  void removeCurrentSession() {
    if (state.draft.sessions.length <= WeeklySchedule.minDays) return;
    final updated = List<EditableProgramSession>.from(state.draft.sessions)
      ..removeAt(state.selectedSessionIndex);
    final relettered = <EditableProgramSession>[];
    for (var i = 0; i < updated.length; i++) {
      relettered.add(
        updated[i].copyWith(
          sessionLetter: String.fromCharCode('A'.codeUnitAt(0) + i),
        ),
      );
    }
    final nextIndex = state.selectedSessionIndex.clamp(
      0,
      relettered.length - 1,
    );
    emit(
      state.copyWith(
        draft: state.draft.copyWith(sessions: List.unmodifiable(relettered)),
        selectedSessionIndex: nextIndex,
        errorMessage: null,
      ),
    );
  }

  void reorderExercise(int oldIndex, int newIndex) {
    final session = activeSession;
    if (oldIndex < 0 || oldIndex >= session.exercises.length) return;
    final targetIndex = newIndex.clamp(0, session.exercises.length - 1);
    if (oldIndex == targetIndex) return;

    final updatedExercises = List<EditableProgramExercise>.from(
      session.exercises,
    );
    final moved = updatedExercises.removeAt(oldIndex);
    updatedExercises.insert(targetIndex, moved);
    _replaceActiveSession(
      session.copyWith(exercises: List.unmodifiable(updatedExercises)),
    );
  }

  void removeExercise(int exerciseIndex) {
    final session = activeSession;
    if (exerciseIndex < 0 || exerciseIndex >= session.exercises.length) return;

    final updatedExercises = List<EditableProgramExercise>.from(
      session.exercises,
    )..removeAt(exerciseIndex);
    _replaceActiveSession(
      session.copyWith(exercises: List.unmodifiable(updatedExercises)),
    );
  }

  void updateExercise(
    int exerciseIndex, {
    required int sets,
    required String repRange,
    required int restSeconds,
    double? loadKg,
  }) {
    final session = activeSession;
    if (exerciseIndex < 0 || exerciseIndex >= session.exercises.length) return;

    final current = session.exercises[exerciseIndex];
    final updatedExercises = List<EditableProgramExercise>.from(
      session.exercises,
    );
    updatedExercises[exerciseIndex] = current.copyWith(
      sets: sets.clamp(1, 10),
      repRange: repRange.trim().isEmpty ? current.repRange : repRange.trim(),
      loadKg: loadKg,
      clearLoad: loadKg == null,
      isEstimatedLoad: false,
      restSeconds: restSeconds.clamp(15, 300),
    );
    _replaceActiveSession(
      session.copyWith(exercises: List.unmodifiable(updatedExercises)),
    );
  }

  void renameActiveSession({
    required String title,
    required TrainingWeekday weekday,
  }) {
    final trimmed = title.trim();
    final updated = activeSession.copyWith(
      weekday: weekday,
      customTitle: trimmed.isEmpty ? null : trimmed,
      clearCustomTitle: trimmed.isEmpty,
    );
    _replaceActiveSession(updated);
  }

  void duplicateActiveSession() {
    if (state.draft.sessions.length >= WeeklySchedule.maxDays) return;
    final source = activeSession;
    final usedDays = state.draft.sessions.map((s) => s.weekday).toSet();
    final nextDay = TrainingWeekday.values.firstWhere(
      (d) => !usedDays.contains(d),
      orElse: () => source.weekday,
    );
    final letter = String.fromCharCode(
      'A'.codeUnitAt(0) + state.draft.sessions.length,
    );
    final clonedExercises = source.exercises.map((exercise) {
      _uidCounter += 1;
      return EditableProgramExercise(
        uid: 'dup_${_uidCounter}_${exercise.exerciseId}',
        exerciseId: exercise.exerciseId,
        name: exercise.name,
        muscleGroup: exercise.muscleGroup,
        equipment: exercise.equipment,
        isCompound: exercise.isCompound,
        sets: exercise.sets,
        repRange: exercise.repRange,
        loadKg: exercise.loadKg,
        isEstimatedLoad: exercise.isEstimatedLoad,
        restSeconds: exercise.restSeconds,
      );
    }).toList();

    final updatedSessions =
        List<EditableProgramSession>.from(state.draft.sessions)..add(
          EditableProgramSession(
            sessionLetter: letter,
            weekday: nextDay,
            focusKey: source.focusKey,
            customTitle: source.customTitle,
            exercises: List.unmodifiable(clonedExercises),
          ),
        );

    emit(
      state.copyWith(
        draft: state.draft.copyWith(
          sessions: List.unmodifiable(updatedSessions),
        ),
        selectedSessionIndex: updatedSessions.length - 1,
        errorMessage: null,
      ),
    );
  }

  void recalculateEstimatedLoads() {
    final session = activeSession;
    final recommended = _generator.generate(_latestSnapshot);
    final defaultLoadsById = <String, ({double? loadKg, bool isEstimated})>{};
    for (final template in _catalog.allExercises()) {
      defaultLoadsById[template.exerciseId] = (
        loadKg: template.estimatedLoadKg,
        isEstimated: template.isEstimatedLoad,
      );
    }
    for (final recSession in recommended.sessions) {
      for (final recEx in recSession.exercises) {
        defaultLoadsById[recEx.exerciseId] = (
          loadKg: recEx.estimatedLoadKg,
          isEstimated: recEx.isEstimatedLoad,
        );
      }
    }

    final refreshed = session.exercises.map((exercise) {
      if (exercise.equipment == ExerciseEquipment.bodyweight) {
        return exercise.copyWith(clearLoad: true, isEstimatedLoad: false);
      }
      final ref = defaultLoadsById[exercise.exerciseId];
      if (ref == null || ref.loadKg == null) {
        return exercise;
      }
      return exercise.copyWith(loadKg: ref.loadKg, isEstimatedLoad: true);
    }).toList();

    _replaceActiveSession(
      session.copyWith(exercises: List.unmodifiable(refreshed)),
    );
  }

  void addExerciseFromCatalog(ProgramExercisePreview template) {
    addExercisesFromCatalog([template]);
  }

  void addExercisesFromCatalog(List<ProgramExercisePreview> templates) {
    if (templates.isEmpty) return;
    final session = activeSession;
    final updatedExercises = List<EditableProgramExercise>.from(
      session.exercises,
    );
    for (final template in templates) {
      _uidCounter += 1;
      final uid = 'added_${_uidCounter}_${template.exerciseId}';
      updatedExercises.add(
        EditableProgramExercise.fromPreview(template, uid: uid),
      );
    }
    _replaceActiveSession(
      session.copyWith(exercises: List.unmodifiable(updatedExercises)),
    );
  }

  void resetToRecommended({
    required String Function(ProgramTitleKey) titleBuilder,
  }) {
    final program = _generator.generate(_latestSnapshot);
    final draft = CustomProgramDraft.fromRecommended(
      program,
      name: titleBuilder(program.titleKey),
    );
    emit(
      state.copyWith(
        draft: draft,
        selectedSessionIndex: 0,
        isEditingName: false,
        errorMessage: null,
      ),
    );
  }

  List<ProgramExercisePreview> searchCatalog(String query) =>
      _catalog.search(query);

  Future<void> saveAndActivate() async {
    if (state.isSubmitting) return;

    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    final result = await _saveCustomProgram(state.draft);
    if (isClosed) return;

    result.when(
      success: (_) => emit(state.copyWith(isSubmitting: false, isSaved: true)),
      error: (failure) => emit(
        state.copyWith(
          isSubmitting: false,
          errorMessage: failure.code ?? failure.message,
        ),
      ),
    );
  }

  void resetNavigationFlags() {
    if (state.isSaved) {
      emit(state.copyWith(isSaved: false));
    }
  }

  void _replaceActiveSession(EditableProgramSession updatedSession) {
    final updatedSessions = List<EditableProgramSession>.from(
      state.draft.sessions,
    );
    updatedSessions[state.selectedSessionIndex] = updatedSession;
    emit(
      state.copyWith(
        draft: state.draft.copyWith(
          sessions: List.unmodifiable(updatedSessions),
        ),
        errorMessage: null,
      ),
    );
  }
}
