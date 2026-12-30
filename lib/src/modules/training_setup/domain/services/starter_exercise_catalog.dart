import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';

/// Top-level muscle category filter chips shown on `SCR-013b · Exercise
/// Catalog Picker`.
enum CatalogMuscleCategory { all, chest, back, legs, shoulders, arms, core }

/// Movement type filter shown on `SCR-013b · Exercise Catalog Picker`.
enum ExerciseMovementFilter { all, compound, isolation }

/// Pure-Dart offline starter exercise catalog for `SCR-013b · Exercise Catalog
/// Picker` until the full `exercise_catalog` module lands.
class StarterExerciseCatalog {
  const StarterExerciseCatalog();

  static const List<ProgramExercisePreview> _catalog = [
    // Chest
    ProgramExercisePreview(
      exerciseId: 'incline_dumbbell_press',
      name: 'Incline Dumbbell Press',
      sets: 3,
      repRange: '8–10',
      restSeconds: 90,
      muscleGroup: ExerciseMuscleGroup.chest,
      equipment: ExerciseEquipment.dumbbell,
      estimatedLoadKg: 16,
      isEstimatedLoad: true,
      synonyms: ['incline db press', 'upper chest', 'chest'],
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
      estimatedLoadKg: 10,
      synonyms: ['chest fly', 'pec fly', 'crossover', 'chest'],
    ),
    ProgramExercisePreview(
      exerciseId: 'weighted_dip',
      name: 'Weighted Dip',
      sets: 3,
      repRange: '8–10',
      restSeconds: 90,
      muscleGroup: ExerciseMuscleGroup.chest,
      equipment: ExerciseEquipment.bodyweight,
      level: ExperienceLevel.intermediate,
      synonyms: ['dip', 'chest dip', 'triceps dip'],
    ),
    ProgramExercisePreview(
      exerciseId: 'machine_chest_press',
      name: 'Machine Chest Press',
      sets: 3,
      repRange: '10–12',
      restSeconds: 75,
      muscleGroup: ExerciseMuscleGroup.chest,
      equipment: ExerciseEquipment.machine,
      estimatedLoadKg: 35,
      isEstimatedLoad: true,
      synonyms: ['chest press', 'seated chest press'],
    ),
    ProgramExercisePreview(
      exerciseId: 'flat_barbell_bench_press',
      name: 'Flat Barbell Bench Press',
      sets: 3,
      repRange: '8–10',
      restSeconds: 90,
      muscleGroup: ExerciseMuscleGroup.chest,
      equipment: ExerciseEquipment.barbell,
      estimatedLoadKg: 35,
      isEstimatedLoad: true,
      synonyms: ['bench press', 'bb bench', 'chest'],
    ),

    // Back
    ProgramExercisePreview(
      exerciseId: 'wide_grip_lat_pulldown',
      name: 'Wide-Grip Lat Pulldown',
      sets: 3,
      repRange: '10–12',
      restSeconds: 75,
      muscleGroup: ExerciseMuscleGroup.back,
      equipment: ExerciseEquipment.cable,
      estimatedLoadKg: 30,
      synonyms: ['lat pulldown', 'pulldown', 'lats', 'back'],
    ),
    ProgramExercisePreview(
      exerciseId: 'barbell_row',
      name: 'Barbell Row',
      sets: 3,
      repRange: '8–10',
      restSeconds: 90,
      muscleGroup: ExerciseMuscleGroup.back,
      equipment: ExerciseEquipment.barbell,
      level: ExperienceLevel.intermediate,
      estimatedLoadKg: 35,
      isEstimatedLoad: true,
      synonyms: ['bent over row', 'bb row', 'back'],
    ),
    ProgramExercisePreview(
      exerciseId: 'seated_cable_row',
      name: 'Seated Cable Row',
      sets: 3,
      repRange: '10–12',
      restSeconds: 75,
      muscleGroup: ExerciseMuscleGroup.back,
      equipment: ExerciseEquipment.cable,
      estimatedLoadKg: 30,
      synonyms: ['seated row', 'cable row', 'back'],
    ),
    ProgramExercisePreview(
      exerciseId: 'pull_up',
      name: 'Pull-Up',
      sets: 3,
      repRange: '6–10',
      restSeconds: 90,
      muscleGroup: ExerciseMuscleGroup.back,
      equipment: ExerciseEquipment.bodyweight,
      level: ExperienceLevel.intermediate,
      synonyms: ['pullup', 'chin up', 'lats'],
    ),

    // Legs
    ProgramExercisePreview(
      exerciseId: 'barbell_back_squat',
      name: 'Barbell Back Squat',
      sets: 3,
      repRange: '8–10',
      restSeconds: 90,
      muscleGroup: ExerciseMuscleGroup.quads,
      equipment: ExerciseEquipment.barbell,
      estimatedLoadKg: 40,
      isEstimatedLoad: true,
      synonyms: ['squat', 'back squat', 'legs', 'quads'],
    ),
    ProgramExercisePreview(
      exerciseId: 'romanian_deadlift',
      name: 'Romanian Deadlift',
      sets: 3,
      repRange: '8–10',
      restSeconds: 90,
      muscleGroup: ExerciseMuscleGroup.hamstrings,
      equipment: ExerciseEquipment.barbell,
      estimatedLoadKg: 45,
      isEstimatedLoad: true,
      synonyms: ['rdl', 'deadlift', 'hamstring', 'legs'],
    ),
    ProgramExercisePreview(
      exerciseId: 'leg_press',
      name: 'Leg Press',
      sets: 3,
      repRange: '10–12',
      restSeconds: 90,
      muscleGroup: ExerciseMuscleGroup.quads,
      equipment: ExerciseEquipment.machine,
      estimatedLoadKg: 60,
      isEstimatedLoad: true,
      synonyms: ['legs', 'quads'],
    ),
    ProgramExercisePreview(
      exerciseId: 'bulgarian_split_squat',
      name: 'Bulgarian Split Squat',
      sets: 3,
      repRange: '10–12',
      restSeconds: 75,
      muscleGroup: ExerciseMuscleGroup.quads,
      equipment: ExerciseEquipment.dumbbell,
      level: ExperienceLevel.intermediate,
      estimatedLoadKg: 10,
      synonyms: ['split squat', 'bss', 'lunge', 'legs'],
    ),
    ProgramExercisePreview(
      exerciseId: 'hip_thrust',
      name: 'Hip Thrust',
      sets: 3,
      repRange: '10–12',
      restSeconds: 90,
      muscleGroup: ExerciseMuscleGroup.glutes,
      equipment: ExerciseEquipment.barbell,
      estimatedLoadKg: 40,
      isEstimatedLoad: true,
      synonyms: ['glute bridge', 'glutes', 'legs'],
    ),
    ProgramExercisePreview(
      exerciseId: 'leg_curl',
      name: 'Leg Curl',
      sets: 3,
      repRange: '10–12',
      restSeconds: 60,
      muscleGroup: ExerciseMuscleGroup.hamstrings,
      equipment: ExerciseEquipment.machine,
      isCompound: false,
      estimatedLoadKg: 25,
      synonyms: ['hamstring curl', 'legs'],
    ),
    ProgramExercisePreview(
      exerciseId: 'leg_extension',
      name: 'Leg Extension',
      sets: 3,
      repRange: '12–15',
      restSeconds: 60,
      muscleGroup: ExerciseMuscleGroup.quads,
      equipment: ExerciseEquipment.machine,
      isCompound: false,
      estimatedLoadKg: 25,
      synonyms: ['quad extension', 'legs'],
    ),
    ProgramExercisePreview(
      exerciseId: 'standing_calf_raise',
      name: 'Standing Calf Raise',
      sets: 3,
      repRange: '12–15',
      restSeconds: 60,
      muscleGroup: ExerciseMuscleGroup.calves,
      equipment: ExerciseEquipment.machine,
      isCompound: false,
      estimatedLoadKg: 30,
      synonyms: ['calf raise', 'calves', 'legs'],
    ),

    // Shoulders
    ProgramExercisePreview(
      exerciseId: 'overhead_press',
      name: 'Overhead Press',
      sets: 3,
      repRange: '8–10',
      restSeconds: 90,
      muscleGroup: ExerciseMuscleGroup.shoulders,
      equipment: ExerciseEquipment.barbell,
      estimatedLoadKg: 25,
      isEstimatedLoad: true,
      synonyms: ['ohp', 'military press', 'shoulder press', 'shoulders'],
    ),
    ProgramExercisePreview(
      exerciseId: 'dumbbell_lateral_raise',
      name: 'Dumbbell Lateral Raise',
      sets: 3,
      repRange: '12–15',
      restSeconds: 60,
      muscleGroup: ExerciseMuscleGroup.shoulders,
      equipment: ExerciseEquipment.dumbbell,
      isCompound: false,
      estimatedLoadKg: 6,
      synonyms: ['side raise', 'lateral raise', 'delts', 'shoulders'],
    ),
    ProgramExercisePreview(
      exerciseId: 'face_pull',
      name: 'Face Pull',
      sets: 3,
      repRange: '12–15',
      restSeconds: 60,
      muscleGroup: ExerciseMuscleGroup.shoulders,
      equipment: ExerciseEquipment.cable,
      isCompound: false,
      estimatedLoadKg: 12,
      synonyms: ['rear delt', 'shoulders'],
    ),
    ProgramExercisePreview(
      exerciseId: 'db_shoulder_press',
      name: 'DB Shoulder Press',
      sets: 3,
      repRange: '10–12',
      restSeconds: 75,
      muscleGroup: ExerciseMuscleGroup.shoulders,
      equipment: ExerciseEquipment.dumbbell,
      estimatedLoadKg: 12,
      isEstimatedLoad: true,
      synonyms: ['seated shoulder press', 'shoulders'],
    ),

    // Arms
    ProgramExercisePreview(
      exerciseId: 'db_curl',
      name: 'DB Curl',
      sets: 3,
      repRange: '12–15',
      restSeconds: 60,
      muscleGroup: ExerciseMuscleGroup.biceps,
      equipment: ExerciseEquipment.dumbbell,
      isCompound: false,
      estimatedLoadKg: 8,
      synonyms: ['bicep curl', 'dumbbell curl', 'arms', 'biceps'],
    ),
    ProgramExercisePreview(
      exerciseId: 'hammer_curl',
      name: 'Hammer Curl',
      sets: 3,
      repRange: '12–15',
      restSeconds: 60,
      muscleGroup: ExerciseMuscleGroup.biceps,
      equipment: ExerciseEquipment.dumbbell,
      isCompound: false,
      estimatedLoadKg: 8,
      synonyms: ['biceps', 'forearms', 'arms'],
    ),
    ProgramExercisePreview(
      exerciseId: 'triceps_pushdown',
      name: 'Triceps Pushdown',
      sets: 3,
      repRange: '12–15',
      restSeconds: 60,
      muscleGroup: ExerciseMuscleGroup.triceps,
      equipment: ExerciseEquipment.cable,
      isCompound: false,
      estimatedLoadKg: 15,
      synonyms: ['cable pushdown', 'rope pushdown', 'arms', 'triceps'],
    ),
    ProgramExercisePreview(
      exerciseId: 'overhead_triceps_extension',
      name: 'Overhead Triceps Extension',
      sets: 3,
      repRange: '12–15',
      restSeconds: 60,
      muscleGroup: ExerciseMuscleGroup.triceps,
      equipment: ExerciseEquipment.cable,
      isCompound: false,
      level: ExperienceLevel.intermediate,
      estimatedLoadKg: 12,
      synonyms: ['tricep extension', 'arms', 'triceps'],
    ),

    // Core
    ProgramExercisePreview(
      exerciseId: 'plank_hold',
      name: 'Plank Hold',
      sets: 3,
      repRange: '45s',
      restSeconds: 60,
      muscleGroup: ExerciseMuscleGroup.core,
      equipment: ExerciseEquipment.bodyweight,
      isCompound: false,
      synonyms: ['plank', 'abs', 'core'],
    ),
    ProgramExercisePreview(
      exerciseId: 'cable_crunch',
      name: 'Cable Crunch',
      sets: 3,
      repRange: '12–15',
      restSeconds: 60,
      muscleGroup: ExerciseMuscleGroup.core,
      equipment: ExerciseEquipment.cable,
      isCompound: false,
      estimatedLoadKg: 15,
      synonyms: ['abs', 'crunch', 'core'],
    ),
  ];

  List<ProgramExercisePreview> allExercises() => _catalog;

  List<ProgramExercisePreview> search(String query) => filter(query: query);

  List<ProgramExercisePreview> filter({
    String query = '',
    CatalogMuscleCategory category = CatalogMuscleCategory.all,
    ExerciseEquipment? equipment,
    ExperienceLevel? level,
    ExerciseMovementFilter movementType = ExerciseMovementFilter.all,
  }) {
    final normalized = query.trim().toLowerCase();
    return _catalog.where((exercise) {
      if (!_matchesCategory(exercise.muscleGroup, category)) return false;
      if (equipment != null && exercise.equipment != equipment) return false;
      if (level != null && exercise.level != level) return false;
      if (movementType == ExerciseMovementFilter.compound &&
          !exercise.isCompound) {
        return false;
      }
      if (movementType == ExerciseMovementFilter.isolation &&
          exercise.isCompound) {
        return false;
      }
      if (normalized.isEmpty) return true;
      return exercise.name.toLowerCase().contains(normalized) ||
          exercise.muscleGroup.name.toLowerCase().contains(normalized) ||
          exercise.equipment.name.toLowerCase().contains(normalized) ||
          exercise.synonyms.any((s) => s.toLowerCase().contains(normalized));
    }).toList();
  }

  bool _matchesCategory(
    ExerciseMuscleGroup muscle,
    CatalogMuscleCategory category,
  ) {
    return switch (category) {
      CatalogMuscleCategory.all => true,
      CatalogMuscleCategory.chest => muscle == ExerciseMuscleGroup.chest,
      CatalogMuscleCategory.back => muscle == ExerciseMuscleGroup.back,
      CatalogMuscleCategory.legs =>
        muscle == ExerciseMuscleGroup.quads ||
            muscle == ExerciseMuscleGroup.hamstrings ||
            muscle == ExerciseMuscleGroup.glutes ||
            muscle == ExerciseMuscleGroup.calves,
      CatalogMuscleCategory.shoulders =>
        muscle == ExerciseMuscleGroup.shoulders,
      CatalogMuscleCategory.arms =>
        muscle == ExerciseMuscleGroup.biceps ||
            muscle == ExerciseMuscleGroup.triceps,
      CatalogMuscleCategory.core =>
        muscle == ExerciseMuscleGroup.core ||
            muscle == ExerciseMuscleGroup.mobility,
    };
  }
}
