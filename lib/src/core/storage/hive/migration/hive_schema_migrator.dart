import 'package:eidara/src/core/storage/hive/adapters/skeleton_workout_local_model.dart';
import 'package:hive_ce/hive.dart';

/// Migrates persisted Hive CE records forward without deleting user source data.
abstract final class HiveSchemaMigrator {
  static Future<int> migrateSkeletonWorkouts(
    Box<SkeletonWorkoutLocalModel> box,
  ) async {
    var migratedCount = 0;
    for (final key in box.keys) {
      final record = box.get(key);
      if (record == null) continue;
      if (record.schemaVersion <
          SkeletonWorkoutLocalModel.currentSchemaVersion) {
        final upgraded = record.copyWith(
          schemaVersion: SkeletonWorkoutLocalModel.currentSchemaVersion,
          notes:
              record.notes ?? 'Migrated from schema v${record.schemaVersion}',
        );
        await box.put(key, upgraded);
        migratedCount++;
      }
    }
    if (migratedCount > 0) {
      await box.flush();
    }
    return migratedCount;
  }
}
