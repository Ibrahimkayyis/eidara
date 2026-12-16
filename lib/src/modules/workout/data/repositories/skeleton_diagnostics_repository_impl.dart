import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eidara/src/core/error/error_mapper.dart';
import 'package:eidara/src/core/firebase/firestore_paths.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/storage/hive/adapters/skeleton_workout_local_model.dart';
import 'package:eidara/src/core/storage/hive/hive_initializer.dart';
import 'package:eidara/src/core/utils/id_generator.dart';
import 'package:eidara/src/modules/workout/domain/repositories/skeleton_diagnostics_repository.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: SkeletonDiagnosticsRepository)
class SkeletonDiagnosticsRepositoryImpl
    implements SkeletonDiagnosticsRepository {
  const SkeletonDiagnosticsRepositoryImpl(
    this._firestore,
    this._crashlytics,
    this._idGenerator,
  );

  final FirebaseFirestore _firestore;
  final FirebaseCrashlytics _crashlytics;
  final IdGenerator _idGenerator;

  @override
  Future<Result<LocalHiveSummary>> saveAndFlushTestWorkout(String uid) async {
    try {
      final box = await HiveInitializer.openUserWorkoutsBox(uid);
      final id = _idGenerator.nextId();
      final record = SkeletonWorkoutLocalModel(
        id: id,
        schemaVersion: SkeletonWorkoutLocalModel.currentSchemaVersion,
        title: 'Push Day Probe',
        status: 'inProgress',
        updatedAtUtc: DateTime.now().toUtc().toIso8601String(),
        syncStatus: 'pendingSync',
        sets: const [
          SkeletonSetLocalModel(
            setNumber: 1,
            weightKg: 60,
            reps: 10,
            completed: true,
          ),
        ],
      );
      await box.put(id, record);
      await box.flush();
      return Success(LocalHiveSummary(count: box.length, latestId: id));
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<LocalHiveSummary>> readLocalTestWorkouts(String uid) async {
    try {
      final box = await HiveInitializer.openUserWorkoutsBox(uid);
      final values = box.values.toList();
      final latest = values.isEmpty ? null : values.last.id;
      return Success(LocalHiveSummary(count: values.length, latestId: latest));
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<String>> writeFirestoreOfflineProbe(String uid) async {
    try {
      final docId = _idGenerator.nextId();
      final docRef = _firestore
          .collection(FirestorePaths.diagnostics(uid))
          .doc(docId);

      // Fire write into Firestore's offline queue; return immediately if offline
      // after short grace window so airplane-mode validation never hangs UI.
      final writeFuture = docRef.set({
        'id': docId,
        'schemaVersion': 1,
        'clientUpdatedAtUtc': DateTime.now().toUtc().toIso8601String(),
        'serverUpdatedAt': FieldValue.serverTimestamp(),
        'source': 'walking_skeleton',
      });

      final synced = await writeFuture
          .then((_) => true)
          .timeout(const Duration(seconds: 3), onTimeout: () => false);

      return Success(synced ? 'synced ($docId)' : 'queued_offline ($docId)');
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  Future<Result<void>> recordNonFatalTestError() async {
    try {
      await _crashlytics.recordError(
        StateError('Eidara walking skeleton non-fatal test error'),
        StackTrace.current,
        reason: 'Walking skeleton Crashlytics verification',
      );
      return const Success(null);
    } on Object catch (e) {
      return ErrorResult(ErrorMapper.map(e));
    }
  }

  @override
  void triggerTestCrash() {
    _crashlytics.crash();
  }
}
