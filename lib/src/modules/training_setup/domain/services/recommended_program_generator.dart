import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_setup_snapshot.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';

/// Deterministic, non-AI program generator covering Bulking/Cutting ×
/// Beginner/Intermediate/Advanced × 1–7 days/week (`Rules.md` §10.1–10.2,
/// `UF-05`).
class RecommendedProgramGenerator {
  const RecommendedProgramGenerator();

  static const int _bulkingBeginnerRest = 90;
  static const int _bulkingIntermediateRest = 90;
  static const int _bulkingAdvancedRest = 120;
  static const int _cuttingBeginnerRest = 75;
  static const int _cuttingIntermediateRest = 60;
  static const int _cuttingAdvancedRest = 60;
  static const int _activeRecoveryRest = 60;

  RecommendedProgram generate(TrainingSetupSnapshot snapshot) {
    final effectiveGoal =
        snapshot.goal == null || snapshot.goal == TrainingGoal.custom
        ? TrainingGoal.bulking
        : snapshot.goal!;
    final effectiveLevel = snapshot.level ?? ExperienceLevel.beginner;
    final effectiveSchedule =
        snapshot.weeklySchedule ?? WeeklySchedule.defaultSchedule();
    final orderedDays = WeeklySchedule.normalizeDays(
      effectiveSchedule.selectedDays,
    );
    final weeklyTarget = orderedDays.length.clamp(
      WeeklySchedule.minDays,
      WeeklySchedule.maxDays,
    );

    final restSeconds = _restSecondsFor(effectiveGoal, effectiveLevel);
    final titleKey = _titleKeyFor(effectiveGoal, weeklyTarget);
    final focusPlan = _focusPlanFor(weeklyTarget);
    final sessions = <ProgramSessionPreview>[];

    for (var i = 0; i < focusPlan.length; i++) {
      final weekday = orderedDays[i];
      final focusKey = focusPlan[i];
      final sessionRest = focusKey == SessionFocusKey.activeRecovery
          ? _activeRecoveryRest
          : restSeconds;
      final exercises = _exercisesFor(
        focusKey: focusKey,
        goal: effectiveGoal,
        level: effectiveLevel,
        baseRestSeconds: sessionRest,
      );

      sessions.add(
        ProgramSessionPreview(
          sessionLetter: String.fromCharCode('A'.codeUnitAt(0) + i),
          weekday: weekday,
          focusKey: focusKey,
          restSeconds: sessionRest,
          exercises: exercises,
        ),
      );
    }

    final templateId =
        '${effectiveGoal.name}_${effectiveLevel.name}_${weeklyTarget}d';

    return RecommendedProgram(
      templateId: templateId,
      titleKey: titleKey,
      goal: effectiveGoal,
      level: effectiveLevel,
      weeklyTarget: weeklyTarget,
      sessions: List.unmodifiable(sessions),
    );
  }

  int _restSecondsFor(TrainingGoal goal, ExperienceLevel level) {
    if (goal == TrainingGoal.cutting) {
      return switch (level) {
        ExperienceLevel.beginner => _cuttingBeginnerRest,
        ExperienceLevel.intermediate => _cuttingIntermediateRest,
        ExperienceLevel.advanced => _cuttingAdvancedRest,
      };
    }
    return switch (level) {
      ExperienceLevel.beginner => _bulkingBeginnerRest,
      ExperienceLevel.intermediate => _bulkingIntermediateRest,
      ExperienceLevel.advanced => _bulkingAdvancedRest,
    };
  }

  ProgramTitleKey _titleKeyFor(TrainingGoal goal, int weeklyTarget) {
    return switch (weeklyTarget) {
      1 => ProgramTitleKey.fullBodyEssentials,
      2 =>
        goal == TrainingGoal.cutting
            ? ProgramTitleKey.fullBodyConditioning
            : ProgramTitleKey.fullBodyEssentials,
      3 =>
        goal == TrainingGoal.cutting
            ? ProgramTitleKey.fullBodyConditioning
            : ProgramTitleKey.fullBodyFoundation,
      4 =>
        goal == TrainingGoal.cutting
            ? ProgramTitleKey.upperLowerCut
            : ProgramTitleKey.upperLowerStrength,
      5 => ProgramTitleKey.hybridPplSplit,
      6 => ProgramTitleKey.pushPullLegs,
      _ => ProgramTitleKey.pplActiveRecovery,
    };
  }

  List<SessionFocusKey> _focusPlanFor(int weeklyTarget) {
    return switch (weeklyTarget) {
      1 => const [SessionFocusKey.fullBodySquatPush],
      2 => const [
        SessionFocusKey.fullBodySquatPush,
        SessionFocusKey.fullBodyHingeOverhead,
      ],
      3 => const [
        SessionFocusKey.fullBodySquatPush,
        SessionFocusKey.fullBodyHingeOverhead,
        SessionFocusKey.fullBodyLegsIncline,
      ],
      4 => const [
        SessionFocusKey.upperStrength,
        SessionFocusKey.lowerStrength,
        SessionFocusKey.upperHypertrophy,
        SessionFocusKey.lowerHypertrophy,
      ],
      5 => const [
        SessionFocusKey.upperStrength,
        SessionFocusKey.lowerStrength,
        SessionFocusKey.pushFocus,
        SessionFocusKey.pullFocus,
        SessionFocusKey.legsFocus,
      ],
      6 => const [
        SessionFocusKey.pushFocus,
        SessionFocusKey.pullFocus,
        SessionFocusKey.legsFocus,
        SessionFocusKey.pushFocus,
        SessionFocusKey.pullFocus,
        SessionFocusKey.legsFocus,
      ],
      _ => const [
        SessionFocusKey.pushFocus,
        SessionFocusKey.pullFocus,
        SessionFocusKey.legsFocus,
        SessionFocusKey.pushFocus,
        SessionFocusKey.pullFocus,
        SessionFocusKey.legsFocus,
        SessionFocusKey.activeRecovery,
      ],
    };
  }

  List<ProgramExercisePreview> _exercisesFor({
    required SessionFocusKey focusKey,
    required TrainingGoal goal,
    required ExperienceLevel level,
    required int baseRestSeconds,
  }) {
    final compoundSets = level == ExperienceLevel.beginner ? 3 : 4;
    final accessorySets = level == ExperienceLevel.advanced ? 4 : 3;
    final compoundReps = goal == TrainingGoal.cutting ? '6–8' : '8–10';
    const secondaryReps = '10–12';
    const isolationReps = '12–15';
    final cableRest = baseRestSeconds > 75 ? 75 : baseRestSeconds;
    const isolationRest = 60;

    ProgramExercisePreview ex(
      String id,
      String name, {
      required int sets,
      required String reps,
      required ExerciseMuscleGroup muscle,
      required ExerciseEquipment equipment,
      required int rest,
      bool compound = true,
      double? loadKg,
      bool estimated = false,
    }) {
      return ProgramExercisePreview(
        exerciseId: id,
        name: name,
        sets: sets,
        repRange: reps,
        restSeconds: rest,
        muscleGroup: muscle,
        equipment: equipment,
        isCompound: compound,
        estimatedLoadKg: loadKg,
        isEstimatedLoad: estimated,
      );
    }

    return switch (focusKey) {
      SessionFocusKey.fullBodySquatPush => [
        ex(
          'barbell_back_squat',
          'Barbell Back Squat',
          sets: compoundSets,
          reps: compoundReps,
          muscle: ExerciseMuscleGroup.quads,
          equipment: ExerciseEquipment.barbell,
          rest: baseRestSeconds,
          loadKg: 40,
          estimated: true,
        ),
        ex(
          'flat_barbell_bench_press',
          'Flat Barbell Bench Press',
          sets: compoundSets,
          reps: compoundReps,
          muscle: ExerciseMuscleGroup.chest,
          equipment: ExerciseEquipment.barbell,
          rest: baseRestSeconds,
          loadKg: 35,
          estimated: true,
        ),
        ex(
          'wide_grip_lat_pulldown',
          'Wide-Grip Lat Pulldown',
          sets: accessorySets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.back,
          equipment: ExerciseEquipment.cable,
          rest: cableRest,
          loadKg: 30,
        ),
        ex(
          'dumbbell_lateral_raise',
          'Dumbbell Lateral Raise',
          sets: accessorySets,
          reps: isolationReps,
          muscle: ExerciseMuscleGroup.shoulders,
          equipment: ExerciseEquipment.dumbbell,
          rest: isolationRest,
          compound: false,
          loadKg: 6,
        ),
        ex(
          'plank_hold',
          'Plank Hold',
          sets: 3,
          reps: '45s',
          muscle: ExerciseMuscleGroup.core,
          equipment: ExerciseEquipment.bodyweight,
          rest: isolationRest,
          compound: false,
        ),
      ],
      SessionFocusKey.fullBodyHingeOverhead => [
        ex(
          'romanian_deadlift',
          'Romanian Deadlift',
          sets: compoundSets,
          reps: compoundReps,
          muscle: ExerciseMuscleGroup.hamstrings,
          equipment: ExerciseEquipment.barbell,
          rest: baseRestSeconds,
          loadKg: 45,
          estimated: true,
        ),
        ex(
          'overhead_press',
          'Overhead Press',
          sets: compoundSets,
          reps: compoundReps,
          muscle: ExerciseMuscleGroup.shoulders,
          equipment: ExerciseEquipment.barbell,
          rest: baseRestSeconds,
          loadKg: 25,
          estimated: true,
        ),
        ex(
          'cable_row',
          'Cable Row',
          sets: accessorySets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.back,
          equipment: ExerciseEquipment.cable,
          rest: cableRest,
          loadKg: 30,
        ),
        ex(
          'walking_lunge',
          'Walking Lunge',
          sets: accessorySets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.quads,
          equipment: ExerciseEquipment.dumbbell,
          rest: cableRest,
          loadKg: 10,
        ),
        ex(
          'face_pull',
          'Face Pull',
          sets: accessorySets,
          reps: isolationReps,
          muscle: ExerciseMuscleGroup.shoulders,
          equipment: ExerciseEquipment.cable,
          rest: isolationRest,
          compound: false,
          loadKg: 12,
        ),
      ],
      SessionFocusKey.fullBodyLegsIncline => [
        ex(
          'leg_press',
          'Leg Press',
          sets: compoundSets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.quads,
          equipment: ExerciseEquipment.machine,
          rest: baseRestSeconds,
          loadKg: 60,
          estimated: true,
        ),
        ex(
          'incline_db_press',
          'Incline DB Press',
          sets: compoundSets,
          reps: compoundReps,
          muscle: ExerciseMuscleGroup.chest,
          equipment: ExerciseEquipment.dumbbell,
          rest: baseRestSeconds,
          loadKg: 14,
          estimated: true,
        ),
        ex(
          'seated_row',
          'Seated Row',
          sets: accessorySets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.back,
          equipment: ExerciseEquipment.cable,
          rest: cableRest,
          loadKg: 30,
        ),
        ex(
          'leg_curl',
          'Leg Curl',
          sets: accessorySets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.hamstrings,
          equipment: ExerciseEquipment.machine,
          rest: isolationRest,
          compound: false,
          loadKg: 25,
        ),
        ex(
          'cable_crunch',
          'Cable Crunch',
          sets: accessorySets,
          reps: isolationReps,
          muscle: ExerciseMuscleGroup.core,
          equipment: ExerciseEquipment.cable,
          rest: isolationRest,
          compound: false,
          loadKg: 15,
        ),
      ],
      SessionFocusKey.upperStrength => [
        ex(
          'flat_barbell_bench_press',
          'Flat Barbell Bench Press',
          sets: compoundSets,
          reps: compoundReps,
          muscle: ExerciseMuscleGroup.chest,
          equipment: ExerciseEquipment.barbell,
          rest: baseRestSeconds,
          loadKg: 40,
          estimated: true,
        ),
        ex(
          'barbell_row',
          'Barbell Row',
          sets: compoundSets,
          reps: compoundReps,
          muscle: ExerciseMuscleGroup.back,
          equipment: ExerciseEquipment.barbell,
          rest: baseRestSeconds,
          loadKg: 35,
          estimated: true,
        ),
        ex(
          'overhead_press',
          'Overhead Press',
          sets: accessorySets,
          reps: compoundReps,
          muscle: ExerciseMuscleGroup.shoulders,
          equipment: ExerciseEquipment.barbell,
          rest: baseRestSeconds,
          loadKg: 25,
        ),
        ex(
          'wide_grip_lat_pulldown',
          'Wide-Grip Lat Pulldown',
          sets: accessorySets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.back,
          equipment: ExerciseEquipment.cable,
          rest: cableRest,
          loadKg: 30,
        ),
        ex(
          'triceps_pushdown',
          'Triceps Pushdown',
          sets: accessorySets,
          reps: isolationReps,
          muscle: ExerciseMuscleGroup.triceps,
          equipment: ExerciseEquipment.cable,
          rest: isolationRest,
          compound: false,
          loadKg: 15,
        ),
      ],
      SessionFocusKey.lowerStrength => [
        ex(
          'barbell_back_squat',
          'Barbell Back Squat',
          sets: compoundSets,
          reps: compoundReps,
          muscle: ExerciseMuscleGroup.quads,
          equipment: ExerciseEquipment.barbell,
          rest: baseRestSeconds,
          loadKg: 45,
          estimated: true,
        ),
        ex(
          'romanian_deadlift',
          'Romanian Deadlift',
          sets: compoundSets,
          reps: compoundReps,
          muscle: ExerciseMuscleGroup.hamstrings,
          equipment: ExerciseEquipment.barbell,
          rest: baseRestSeconds,
          loadKg: 45,
          estimated: true,
        ),
        ex(
          'leg_press',
          'Leg Press',
          sets: accessorySets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.quads,
          equipment: ExerciseEquipment.machine,
          rest: cableRest,
          loadKg: 60,
        ),
        ex(
          'leg_curl',
          'Leg Curl',
          sets: accessorySets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.hamstrings,
          equipment: ExerciseEquipment.machine,
          rest: isolationRest,
          compound: false,
          loadKg: 25,
        ),
        ex(
          'standing_calf_raise',
          'Standing Calf Raise',
          sets: accessorySets,
          reps: isolationReps,
          muscle: ExerciseMuscleGroup.calves,
          equipment: ExerciseEquipment.machine,
          rest: isolationRest,
          compound: false,
          loadKg: 30,
        ),
      ],
      SessionFocusKey.upperHypertrophy => [
        ex(
          'incline_db_press',
          'Incline DB Press',
          sets: compoundSets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.chest,
          equipment: ExerciseEquipment.dumbbell,
          rest: baseRestSeconds,
          loadKg: 16,
          estimated: true,
        ),
        ex(
          'seated_row',
          'Seated Row',
          sets: compoundSets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.back,
          equipment: ExerciseEquipment.cable,
          rest: cableRest,
          loadKg: 35,
        ),
        ex(
          'db_shoulder_press',
          'DB Shoulder Press',
          sets: accessorySets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.shoulders,
          equipment: ExerciseEquipment.dumbbell,
          rest: cableRest,
          loadKg: 12,
        ),
        ex(
          'dumbbell_lateral_raise',
          'Dumbbell Lateral Raise',
          sets: accessorySets,
          reps: isolationReps,
          muscle: ExerciseMuscleGroup.shoulders,
          equipment: ExerciseEquipment.dumbbell,
          rest: isolationRest,
          compound: false,
          loadKg: 6,
        ),
        ex(
          'db_curl',
          'DB Curl',
          sets: accessorySets,
          reps: isolationReps,
          muscle: ExerciseMuscleGroup.biceps,
          equipment: ExerciseEquipment.dumbbell,
          rest: isolationRest,
          compound: false,
          loadKg: 8,
        ),
      ],
      SessionFocusKey.lowerHypertrophy => [
        ex(
          'bulgarian_split_squat',
          'Bulgarian Split Squat',
          sets: compoundSets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.quads,
          equipment: ExerciseEquipment.dumbbell,
          rest: baseRestSeconds,
          loadKg: 10,
          estimated: true,
        ),
        ex(
          'hip_thrust',
          'Hip Thrust',
          sets: compoundSets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.glutes,
          equipment: ExerciseEquipment.barbell,
          rest: baseRestSeconds,
          loadKg: 40,
        ),
        ex(
          'leg_extension',
          'Leg Extension',
          sets: accessorySets,
          reps: isolationReps,
          muscle: ExerciseMuscleGroup.quads,
          equipment: ExerciseEquipment.machine,
          rest: isolationRest,
          compound: false,
          loadKg: 25,
        ),
        ex(
          'leg_curl',
          'Leg Curl',
          sets: accessorySets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.hamstrings,
          equipment: ExerciseEquipment.machine,
          rest: isolationRest,
          compound: false,
          loadKg: 25,
        ),
        ex(
          'plank_hold',
          'Plank Hold',
          sets: 3,
          reps: '45s',
          muscle: ExerciseMuscleGroup.core,
          equipment: ExerciseEquipment.bodyweight,
          rest: isolationRest,
          compound: false,
        ),
      ],
      SessionFocusKey.pushFocus => [
        ex(
          'flat_barbell_bench_press',
          'Flat Barbell Bench Press',
          sets: compoundSets,
          reps: compoundReps,
          muscle: ExerciseMuscleGroup.chest,
          equipment: ExerciseEquipment.barbell,
          rest: baseRestSeconds,
          loadKg: 40,
          estimated: true,
        ),
        ex(
          'incline_db_press',
          'Incline DB Press',
          sets: compoundSets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.chest,
          equipment: ExerciseEquipment.dumbbell,
          rest: baseRestSeconds,
          loadKg: 16,
        ),
        ex(
          'overhead_press',
          'Overhead Press',
          sets: accessorySets,
          reps: compoundReps,
          muscle: ExerciseMuscleGroup.shoulders,
          equipment: ExerciseEquipment.barbell,
          rest: baseRestSeconds,
          loadKg: 25,
        ),
        ex(
          'dumbbell_lateral_raise',
          'Dumbbell Lateral Raise',
          sets: accessorySets,
          reps: isolationReps,
          muscle: ExerciseMuscleGroup.shoulders,
          equipment: ExerciseEquipment.dumbbell,
          rest: isolationRest,
          compound: false,
          loadKg: 6,
        ),
        ex(
          'triceps_pushdown',
          'Triceps Pushdown',
          sets: accessorySets,
          reps: isolationReps,
          muscle: ExerciseMuscleGroup.triceps,
          equipment: ExerciseEquipment.cable,
          rest: isolationRest,
          compound: false,
          loadKg: 15,
        ),
      ],
      SessionFocusKey.pullFocus => [
        ex(
          'barbell_row',
          'Barbell Row',
          sets: compoundSets,
          reps: compoundReps,
          muscle: ExerciseMuscleGroup.back,
          equipment: ExerciseEquipment.barbell,
          rest: baseRestSeconds,
          loadKg: 35,
          estimated: true,
        ),
        ex(
          'wide_grip_lat_pulldown',
          'Wide-Grip Lat Pulldown',
          sets: compoundSets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.back,
          equipment: ExerciseEquipment.cable,
          rest: cableRest,
          loadKg: 30,
        ),
        ex(
          'cable_row',
          'Cable Row',
          sets: accessorySets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.back,
          equipment: ExerciseEquipment.cable,
          rest: cableRest,
          loadKg: 30,
        ),
        ex(
          'face_pull',
          'Face Pull',
          sets: accessorySets,
          reps: isolationReps,
          muscle: ExerciseMuscleGroup.shoulders,
          equipment: ExerciseEquipment.cable,
          rest: isolationRest,
          compound: false,
          loadKg: 12,
        ),
        ex(
          'db_curl',
          'DB Curl',
          sets: accessorySets,
          reps: isolationReps,
          muscle: ExerciseMuscleGroup.biceps,
          equipment: ExerciseEquipment.dumbbell,
          rest: isolationRest,
          compound: false,
          loadKg: 8,
        ),
      ],
      SessionFocusKey.legsFocus => [
        ex(
          'barbell_back_squat',
          'Barbell Back Squat',
          sets: compoundSets,
          reps: compoundReps,
          muscle: ExerciseMuscleGroup.quads,
          equipment: ExerciseEquipment.barbell,
          rest: baseRestSeconds,
          loadKg: 45,
          estimated: true,
        ),
        ex(
          'romanian_deadlift',
          'Romanian Deadlift',
          sets: compoundSets,
          reps: compoundReps,
          muscle: ExerciseMuscleGroup.hamstrings,
          equipment: ExerciseEquipment.barbell,
          rest: baseRestSeconds,
          loadKg: 45,
          estimated: true,
        ),
        ex(
          'leg_press',
          'Leg Press',
          sets: accessorySets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.quads,
          equipment: ExerciseEquipment.machine,
          rest: cableRest,
          loadKg: 60,
        ),
        ex(
          'leg_curl',
          'Leg Curl',
          sets: accessorySets,
          reps: secondaryReps,
          muscle: ExerciseMuscleGroup.hamstrings,
          equipment: ExerciseEquipment.machine,
          rest: isolationRest,
          compound: false,
          loadKg: 25,
        ),
        ex(
          'standing_calf_raise',
          'Standing Calf Raise',
          sets: accessorySets,
          reps: isolationReps,
          muscle: ExerciseMuscleGroup.calves,
          equipment: ExerciseEquipment.machine,
          rest: isolationRest,
          compound: false,
          loadKg: 30,
        ),
      ],
      SessionFocusKey.activeRecovery => [
        ex(
          'cat_cow_mobility',
          'Cat-Cow Flow',
          sets: 2,
          reps: '60s',
          muscle: ExerciseMuscleGroup.mobility,
          equipment: ExerciseEquipment.bodyweight,
          rest: isolationRest,
          compound: false,
        ),
        ex(
          'hip_flexor_stretch',
          '90/90 Hip Mobility',
          sets: 2,
          reps: '60s',
          muscle: ExerciseMuscleGroup.mobility,
          equipment: ExerciseEquipment.bodyweight,
          rest: isolationRest,
          compound: false,
        ),
        ex(
          'thoracic_rotation',
          'Thoracic Rotation',
          sets: 2,
          reps: '10–12',
          muscle: ExerciseMuscleGroup.mobility,
          equipment: ExerciseEquipment.bodyweight,
          rest: isolationRest,
          compound: false,
        ),
        ex(
          'dead_bug',
          'Dead Bug',
          sets: 3,
          reps: '10–12',
          muscle: ExerciseMuscleGroup.core,
          equipment: ExerciseEquipment.bodyweight,
          rest: isolationRest,
          compound: false,
        ),
        ex(
          'incline_walk',
          'Incline Brisk Walk',
          sets: 1,
          reps: '20m',
          muscle: ExerciseMuscleGroup.mobility,
          equipment: ExerciseEquipment.bodyweight,
          rest: isolationRest,
          compound: false,
        ),
      ],
    };
  }
}
