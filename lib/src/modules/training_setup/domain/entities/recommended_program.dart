import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:equatable/equatable.dart';

/// Localized title keys for deterministic recommended programs (`SCR-009`).
enum ProgramTitleKey {
  fullBodyFoundation,
  fullBodyEssentials,
  fullBodyConditioning,
  upperLowerStrength,
  upperLowerCut,
  hybridPplSplit,
  pushPullLegs,
  pplActiveRecovery,
}

/// Localized focus keys for individual training sessions (`SCR-009`).
enum SessionFocusKey {
  fullBodySquatPush,
  fullBodyHingeOverhead,
  fullBodyLegsIncline,
  upperStrength,
  lowerStrength,
  upperHypertrophy,
  lowerHypertrophy,
  pushFocus,
  pullFocus,
  legsFocus,
  activeRecovery,
}

/// Primary muscle group labels displayed in the Session Bottom Sheet &
/// `SCR-013 · Program Builder`.
enum ExerciseMuscleGroup {
  quads,
  chest,
  back,
  shoulders,
  core,
  hamstrings,
  glutes,
  calves,
  biceps,
  triceps,
  mobility,
}

/// Equipment category labels displayed in the Session Bottom Sheet &
/// `SCR-013 · Program Builder`.
enum ExerciseEquipment { barbell, cable, dumbbell, machine, bodyweight }

/// Preview metadata for a single exercise inside a recommended session.
final class ProgramExercisePreview extends Equatable {
  const ProgramExercisePreview({
    required this.exerciseId,
    required this.name,
    required this.sets,
    required this.repRange,
    required this.restSeconds,
    required this.muscleGroup,
    required this.equipment,
    this.isCompound = true,
    this.estimatedLoadKg,
    this.isEstimatedLoad = false,
    this.level = ExperienceLevel.beginner,
    this.synonyms = const <String>[],
  });

  final String exerciseId;
  final String name;
  final int sets;
  final String repRange;
  final int restSeconds;
  final ExerciseMuscleGroup muscleGroup;
  final ExerciseEquipment equipment;
  final bool isCompound;
  final double? estimatedLoadKg;
  final bool isEstimatedLoad;
  final ExperienceLevel level;
  final List<String> synonyms;

  String get prescription => '$sets×$repRange';

  @override
  List<Object?> get props => [
    exerciseId,
    name,
    sets,
    repRange,
    restSeconds,
    muscleGroup,
    equipment,
    isCompound,
    estimatedLoadKg,
    isEstimatedLoad,
    level,
    synonyms,
  ];
}

/// Preview metadata for a single weekly training session (`UF-05`).
final class ProgramSessionPreview extends Equatable {
  const ProgramSessionPreview({
    required this.sessionLetter,
    required this.weekday,
    required this.focusKey,
    required this.restSeconds,
    required this.exercises,
  });

  final String sessionLetter;
  final TrainingWeekday weekday;
  final SessionFocusKey focusKey;
  final int restSeconds;
  final List<ProgramExercisePreview> exercises;

  int get totalSets => exercises.fold(0, (sum, e) => sum + e.sets);

  /// Deterministic duration estimate rounded to nearest 5 minutes.
  int get estimatedDurationMinutes {
    if (exercises.isEmpty) return 0;
    final totalSeconds = exercises.fold<int>(
      0,
      (sum, e) => sum + e.sets * (60 + e.restSeconds) + 180,
    );
    final rounded = ((totalSeconds / 60) / 5).round() * 5;
    return rounded < 15 ? 15 : rounded;
  }

  @override
  List<Object?> get props => [
    sessionLetter,
    weekday,
    focusKey,
    restSeconds,
    exercises,
  ];
}

/// Complete deterministic program recommendation preview (`SCR-009`, `UF-05`).
final class RecommendedProgram extends Equatable {
  const RecommendedProgram({
    required this.templateId,
    required this.titleKey,
    required this.goal,
    required this.level,
    required this.weeklyTarget,
    required this.sessions,
  });

  final String templateId;
  final ProgramTitleKey titleKey;
  final TrainingGoal goal;
  final ExperienceLevel level;
  final int weeklyTarget;
  final List<ProgramSessionPreview> sessions;

  @override
  List<Object?> get props => [
    templateId,
    titleKey,
    goal,
    level,
    weeklyTarget,
    sessions,
  ];
}
