import 'package:eidara/src/core/storage/hive/adapters/hive_adapters.dart';
import 'package:eidara/src/core/storage/hive/adapters/skeleton_workout_local_model.dart';
import 'package:eidara/src/core/storage/hive/hive_box_names.dart';
import 'package:eidara/src/core/storage/hive/migration/hive_schema_migrator.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

/// Manages Hive CE initialization, adapter registration, and UID-scoped boxes.
class HiveInitializer {
  HiveInitializer._();

  static bool _initialized = false;
  static String? _activeUserUid;

  static bool get isInitialized => _initialized;
  static String? get activeUserUid => _activeUserUid;

  static Future<void> initialize({String? testDirectoryPath}) async {
    if (_initialized) return;
    if (testDirectoryPath != null) {
      Hive.init(testDirectoryPath);
    } else {
      await Hive.initFlutter();
    }
    _registerAdapters();
    _initialized = true;
  }

  static void _registerAdapters() {
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(SkeletonWorkoutLocalModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(SkeletonSetLocalModelAdapter());
    }
  }

  /// Resets initialization flag in tests after `Hive.close()`.
  static void resetForTesting() {
    _initialized = false;
    _activeUserUid = null;
  }

  /// Opens the UID-scoped workouts box, strictly closing any previously
  /// opened user's namespace first (`Rules.md` account isolation).
  static Future<Box<SkeletonWorkoutLocalModel>> openUserWorkoutsBox(
    String uid,
  ) async {
    final previousUid = _activeUserUid;
    if (previousUid != null && previousUid != uid) {
      await closeUserBoxes(previousUid);
    }

    final name = HiveBoxNames.forUser(
      uid: uid,
      boxSuffix: HiveBoxNames.workoutsSuffix,
    );
    final box = Hive.isBoxOpen(name)
        ? Hive.box<SkeletonWorkoutLocalModel>(name)
        : await Hive.openBox<SkeletonWorkoutLocalModel>(name);
    await HiveSchemaMigrator.migrateSkeletonWorkouts(box);
    _activeUserUid = uid;
    return box;
  }

  static Future<void> closeUserBoxes(String uid) async {
    final name = HiveBoxNames.forUser(
      uid: uid,
      boxSuffix: HiveBoxNames.workoutsSuffix,
    );
    if (Hive.isBoxOpen(name)) {
      await Hive.box<SkeletonWorkoutLocalModel>(name).close();
    }
    if (_activeUserUid == uid) {
      _activeUserUid = null;
    }
  }
}
