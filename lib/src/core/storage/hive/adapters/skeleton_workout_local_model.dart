import 'package:freezed_annotation/freezed_annotation.dart';

part 'skeleton_workout_local_model.freezed.dart';
part 'skeleton_workout_local_model.g.dart';

/// Walking-skeleton Hive CE aggregate record validating Freezed + JSON +
/// `hive_ce_generator` coexistence, stable IDs, and schema versioning (`ADR-001`).
@freezed
abstract class SkeletonWorkoutLocalModel with _$SkeletonWorkoutLocalModel {
  const factory SkeletonWorkoutLocalModel({
    required String id,
    required int schemaVersion,
    required String title,
    required String status,
    required String updatedAtUtc,
    required String syncStatus,
    required List<SkeletonSetLocalModel> sets,
    String? notes,
  }) = _SkeletonWorkoutLocalModel;

  factory SkeletonWorkoutLocalModel.fromJson(Map<String, dynamic> json) =>
      _$SkeletonWorkoutLocalModelFromJson(json);

  static const int currentSchemaVersion = 2;
}

@freezed
abstract class SkeletonSetLocalModel with _$SkeletonSetLocalModel {
  const factory SkeletonSetLocalModel({
    required int setNumber,
    required double weightKg,
    required int reps,
    required bool completed,
    @Default(false) bool isWarmup,
  }) = _SkeletonSetLocalModel;

  factory SkeletonSetLocalModel.fromJson(Map<String, dynamic> json) =>
      _$SkeletonSetLocalModelFromJson(json);
}
