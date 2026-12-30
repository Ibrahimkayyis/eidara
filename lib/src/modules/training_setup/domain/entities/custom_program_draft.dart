import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:equatable/equatable.dart';

/// Mutable-via-copy exercise entry inside `SCR-013 · Program Builder`.
final class EditableProgramExercise extends Equatable {
  const EditableProgramExercise({
    required this.uid,
    required this.exerciseId,
    required this.name,
    required this.muscleGroup,
    required this.equipment,
    required this.isCompound,
    required this.sets,
    required this.repRange,
    required this.restSeconds,
    this.loadKg,
    this.isEstimatedLoad = false,
  });

  factory EditableProgramExercise.fromPreview(
    ProgramExercisePreview preview, {
    required String uid,
  }) {
    return EditableProgramExercise(
      uid: uid,
      exerciseId: preview.exerciseId,
      name: preview.name,
      muscleGroup: preview.muscleGroup,
      equipment: preview.equipment,
      isCompound: preview.isCompound,
      sets: preview.sets,
      repRange: preview.repRange,
      loadKg: preview.estimatedLoadKg,
      isEstimatedLoad: preview.isEstimatedLoad,
      restSeconds: preview.restSeconds,
    );
  }

  final String uid;
  final String exerciseId;
  final String name;
  final ExerciseMuscleGroup muscleGroup;
  final ExerciseEquipment equipment;
  final bool isCompound;
  final int sets;
  final String repRange;
  final double? loadKg;
  final bool isEstimatedLoad;
  final int restSeconds;

  EditableProgramExercise copyWith({
    int? sets,
    String? repRange,
    double? loadKg,
    bool clearLoad = false,
    bool? isEstimatedLoad,
    int? restSeconds,
  }) {
    return EditableProgramExercise(
      uid: uid,
      exerciseId: exerciseId,
      name: name,
      muscleGroup: muscleGroup,
      equipment: equipment,
      isCompound: isCompound,
      sets: sets ?? this.sets,
      repRange: repRange ?? this.repRange,
      loadKg: clearLoad ? null : (loadKg ?? this.loadKg),
      isEstimatedLoad: isEstimatedLoad ?? this.isEstimatedLoad,
      restSeconds: restSeconds ?? this.restSeconds,
    );
  }

  @override
  List<Object?> get props => [
    uid,
    exerciseId,
    name,
    muscleGroup,
    equipment,
    isCompound,
    sets,
    repRange,
    loadKg,
    isEstimatedLoad,
    restSeconds,
  ];
}

/// Editable session day inside `SCR-013 · Program Builder`.
final class EditableProgramSession extends Equatable {
  const EditableProgramSession({
    required this.sessionLetter,
    required this.weekday,
    required this.focusKey,
    required this.exercises,
    this.customTitle,
  });

  final String sessionLetter;
  final TrainingWeekday weekday;
  final SessionFocusKey focusKey;
  final List<EditableProgramExercise> exercises;
  final String? customTitle;

  EditableProgramSession copyWith({
    String? sessionLetter,
    TrainingWeekday? weekday,
    SessionFocusKey? focusKey,
    List<EditableProgramExercise>? exercises,
    String? customTitle,
    bool clearCustomTitle = false,
  }) {
    return EditableProgramSession(
      sessionLetter: sessionLetter ?? this.sessionLetter,
      weekday: weekday ?? this.weekday,
      focusKey: focusKey ?? this.focusKey,
      exercises: exercises ?? this.exercises,
      customTitle: clearCustomTitle ? null : (customTitle ?? this.customTitle),
    );
  }

  @override
  List<Object?> get props => [
    sessionLetter,
    weekday,
    focusKey,
    exercises,
    customTitle,
  ];
}

/// Editable copy of a recommended or custom training program (`UF-06`).
final class CustomProgramDraft extends Equatable {
  const CustomProgramDraft({
    required this.id,
    required this.name,
    required this.sessions,
    this.sourceTemplateId,
  });

  factory CustomProgramDraft.fromRecommended(
    RecommendedProgram program, {
    required String name,
  }) {
    final sessions = <EditableProgramSession>[];
    for (var s = 0; s < program.sessions.length; s++) {
      final session = program.sessions[s];
      final exercises = <EditableProgramExercise>[];
      for (var e = 0; e < session.exercises.length; e++) {
        final preview = session.exercises[e];
        exercises.add(
          EditableProgramExercise.fromPreview(
            preview,
            uid: '${session.sessionLetter}_${e}_${preview.exerciseId}',
          ),
        );
      }
      sessions.add(
        EditableProgramSession(
          sessionLetter: session.sessionLetter,
          weekday: session.weekday,
          focusKey: session.focusKey,
          exercises: List.unmodifiable(exercises),
        ),
      );
    }

    return CustomProgramDraft(
      id: 'custom_${program.templateId}',
      name: name,
      sourceTemplateId: program.templateId,
      sessions: List.unmodifiable(sessions),
    );
  }

  final String id;
  final String name;
  final String? sourceTemplateId;
  final List<EditableProgramSession> sessions;

  bool get hasValidName => name.trim().isNotEmpty;

  bool get hasValidSessions =>
      sessions.isNotEmpty && sessions.every((s) => s.exercises.isNotEmpty);

  bool get isValid => hasValidName && hasValidSessions;

  CustomProgramDraft copyWith({
    String? name,
    List<EditableProgramSession>? sessions,
  }) {
    return CustomProgramDraft(
      id: id,
      name: name ?? this.name,
      sourceTemplateId: sourceTemplateId,
      sessions: sessions ?? this.sessions,
    );
  }

  @override
  List<Object?> get props => [id, name, sourceTemplateId, sessions];
}
