// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'skeleton_workout_local_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SkeletonWorkoutLocalModel _$SkeletonWorkoutLocalModelFromJson(
  Map<String, dynamic> json,
) => _SkeletonWorkoutLocalModel(
  id: json['id'] as String,
  schemaVersion: (json['schemaVersion'] as num).toInt(),
  title: json['title'] as String,
  status: json['status'] as String,
  updatedAtUtc: json['updatedAtUtc'] as String,
  syncStatus: json['syncStatus'] as String,
  sets: (json['sets'] as List<dynamic>)
      .map((e) => SkeletonSetLocalModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$SkeletonWorkoutLocalModelToJson(
  _SkeletonWorkoutLocalModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'schemaVersion': instance.schemaVersion,
  'title': instance.title,
  'status': instance.status,
  'updatedAtUtc': instance.updatedAtUtc,
  'syncStatus': instance.syncStatus,
  'sets': instance.sets,
  'notes': instance.notes,
};

_SkeletonSetLocalModel _$SkeletonSetLocalModelFromJson(
  Map<String, dynamic> json,
) => _SkeletonSetLocalModel(
  setNumber: (json['setNumber'] as num).toInt(),
  weightKg: (json['weightKg'] as num).toDouble(),
  reps: (json['reps'] as num).toInt(),
  completed: json['completed'] as bool,
  isWarmup: json['isWarmup'] as bool? ?? false,
);

Map<String, dynamic> _$SkeletonSetLocalModelToJson(
  _SkeletonSetLocalModel instance,
) => <String, dynamic>{
  'setNumber': instance.setNumber,
  'weightKg': instance.weightKg,
  'reps': instance.reps,
  'completed': instance.completed,
  'isWarmup': instance.isWarmup,
};
