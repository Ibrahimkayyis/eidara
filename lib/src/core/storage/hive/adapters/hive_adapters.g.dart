// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_adapters.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class SkeletonWorkoutLocalModelAdapter
    extends TypeAdapter<SkeletonWorkoutLocalModel> {
  @override
  final typeId = 0;

  @override
  SkeletonWorkoutLocalModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SkeletonWorkoutLocalModel(
      id: fields[0] as String,
      schemaVersion: (fields[1] as num).toInt(),
      title: fields[2] as String,
      status: fields[3] as String,
      updatedAtUtc: fields[4] as String,
      syncStatus: fields[5] as String,
      sets: (fields[6] as List).cast<SkeletonSetLocalModel>(),
      notes: fields[7] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, SkeletonWorkoutLocalModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.schemaVersion)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.status)
      ..writeByte(4)
      ..write(obj.updatedAtUtc)
      ..writeByte(5)
      ..write(obj.syncStatus)
      ..writeByte(6)
      ..write(obj.sets)
      ..writeByte(7)
      ..write(obj.notes);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SkeletonWorkoutLocalModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SkeletonSetLocalModelAdapter extends TypeAdapter<SkeletonSetLocalModel> {
  @override
  final typeId = 1;

  @override
  SkeletonSetLocalModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SkeletonSetLocalModel(
      setNumber: (fields[0] as num).toInt(),
      weightKg: (fields[1] as num).toDouble(),
      reps: (fields[2] as num).toInt(),
      completed: fields[3] as bool,
      isWarmup: fields[4] == null ? false : fields[4] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, SkeletonSetLocalModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.setNumber)
      ..writeByte(1)
      ..write(obj.weightKg)
      ..writeByte(2)
      ..write(obj.reps)
      ..writeByte(3)
      ..write(obj.completed)
      ..writeByte(4)
      ..write(obj.isWarmup);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SkeletonSetLocalModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
