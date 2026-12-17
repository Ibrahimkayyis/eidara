import 'dart:io';

import 'package:eidara/src/core/storage/hive/adapters/skeleton_workout_local_model.dart';
import 'package:eidara/src/core/storage/hive/hive_initializer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('eidara_hive_test_');
    HiveInitializer.resetForTesting();
    await HiveInitializer.initialize(testDirectoryPath: tempDir.path);
  });

  tearDown(() async {
    await Hive.close();
    HiveInitializer.resetForTesting();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  group('Hive CE Walking Skeleton Validation (ADR-001)', () {
    test(
      'persists aggregate workout + sets after flush, close, and reopen',
      () async {
        const uid = 'user_alpha';
        const record = SkeletonWorkoutLocalModel(
          id: 'session-001',
          schemaVersion: SkeletonWorkoutLocalModel.currentSchemaVersion,
          title: 'Push Day',
          status: 'inProgress',
          updatedAtUtc: '2026-12-15T08:00:00.000Z',
          syncStatus: 'pendingSync',
          sets: [
            SkeletonSetLocalModel(
              setNumber: 1,
              weightKg: 60,
              reps: 10,
              completed: true,
            ),
            SkeletonSetLocalModel(
              setNumber: 2,
              weightKg: 62.5,
              reps: 8,
              completed: false,
            ),
          ],
        );

        final box = await HiveInitializer.openUserWorkoutsBox(uid);
        await box.put(record.id, record);
        await box.flush();
        await HiveInitializer.closeUserBoxes(uid);

        // Reopen box simulating process restart / force-close recovery.
        final reopened = await HiveInitializer.openUserWorkoutsBox(uid);
        final restored = reopened.get('session-001');

        expect(restored, isNotNull);
        expect(restored, equals(record));
        expect(restored!.sets, hasLength(2));
        expect(restored.sets[1].weightKg, 62.5);
      },
    );

    test(
      'migrates schema v1 record to current schema version without data loss',
      () async {
        const uid = 'user_migrate';
        final box = await HiveInitializer.openUserWorkoutsBox(uid);
        const legacyRecord = SkeletonWorkoutLocalModel(
          id: 'legacy-001',
          schemaVersion: 1,
          title: 'Pull Day v1',
          status: 'completed',
          updatedAtUtc: '2026-12-10T08:00:00.000Z',
          syncStatus: 'synced',
          sets: [
            SkeletonSetLocalModel(
              setNumber: 1,
              weightKg: 80,
              reps: 8,
              completed: true,
            ),
          ],
        );
        await box.put(legacyRecord.id, legacyRecord);
        await box.flush();
        await HiveInitializer.closeUserBoxes(uid);

        final reopened = await HiveInitializer.openUserWorkoutsBox(uid);
        final migrated = reopened.get('legacy-001');

        expect(migrated, isNotNull);
        expect(
          migrated!.schemaVersion,
          SkeletonWorkoutLocalModel.currentSchemaVersion,
        );
        expect(migrated.title, 'Pull Day v1');
        expect(migrated.sets.single.weightKg, 80);
        expect(migrated.notes, contains('v1'));
      },
    );

    test('isolates local boxes strictly per Firebase UID namespace', () async {
      final boxA = await HiveInitializer.openUserWorkoutsBox('uid_account_a');
      await boxA.put(
        'secret-a',
        const SkeletonWorkoutLocalModel(
          id: 'secret-a',
          schemaVersion: SkeletonWorkoutLocalModel.currentSchemaVersion,
          title: 'Account A Private Session',
          status: 'completed',
          updatedAtUtc: '2026-12-15T09:00:00.000Z',
          syncStatus: 'pendingSync',
          sets: [],
        ),
      );
      await boxA.flush();
      await HiveInitializer.closeUserBoxes('uid_account_a');

      final boxB = await HiveInitializer.openUserWorkoutsBox('uid_account_b');
      expect(boxB.isEmpty, isTrue);
      expect(boxB.get('secret-a'), isNull);
    });

    test(
      'automatically closes previous UID box when switching active user',
      () async {
        final boxA = await HiveInitializer.openUserWorkoutsBox('uid_first');
        expect(boxA.isOpen, isTrue);
        expect(HiveInitializer.activeUserUid, 'uid_first');

        final boxB = await HiveInitializer.openUserWorkoutsBox('uid_second');
        expect(boxA.isOpen, isFalse);
        expect(boxB.isOpen, isTrue);
        expect(HiveInitializer.activeUserUid, 'uid_second');
      },
    );
  });
}
