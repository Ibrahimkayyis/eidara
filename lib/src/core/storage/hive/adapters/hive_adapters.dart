import 'package:eidara/src/core/storage/hive/adapters/skeleton_workout_local_model.dart';
import 'package:hive_ce/hive.dart';

part 'hive_adapters.g.dart';

/// Central Hive CE adapter specification (`typeId` values are stable & permanent).
@GenerateAdapters([
  AdapterSpec<SkeletonWorkoutLocalModel>(),
  AdapterSpec<SkeletonSetLocalModel>(),
])
// Anchor declaration required by hive_ce_generator's @GenerateAdapters.
// ignore: unused_element
void _() {}
