import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eidara/src/modules/training_setup/data/datasources/training_setup_local_datasource.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/custom_program_draft.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:injectable/injectable.dart';

/// Best-effort Firestore sync for training setup (`UF-04`).
///
/// Failures are swallowed intentionally so offline setup is never blocked.
@lazySingleton
class TrainingSetupRemoteDataSource {
  const TrainingSetupRemoteDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  Future<void> syncGoalBestEffort(String uid, TrainingGoal goal) {
    return _mergeTrainingSetupBestEffort(uid, {
      'goal': goal.name,
      'skipped': false,
    });
  }

  Future<void> syncLevelBestEffort(String uid, ExperienceLevel level) {
    return _mergeTrainingSetupBestEffort(uid, {
      'level': level.name,
      'skipped': false,
    });
  }

  Future<void> syncWeeklyScheduleBestEffort(
    String uid,
    WeeklySchedule schedule,
  ) {
    return _mergeTrainingSetupBestEffort(uid, {
      'weeklyTarget': schedule.weeklyTarget,
      'trainingDays': schedule.selectedDays.map((d) => d.name).toList(),
      'skipped': false,
    });
  }

  Future<void> syncSetupCompletedBestEffort(
    String uid, {
    required String programTemplateId,
    required bool customizeRequested,
  }) {
    return _mergeTrainingSetupBestEffort(uid, {
      'activeProgramTemplateId': programTemplateId,
      'customizeRequested': customizeRequested,
      'completed': true,
      'skipped': false,
    });
  }

  Future<void> syncCustomProgramBestEffort(
    String uid,
    CustomProgramDraft draft,
  ) {
    return _mergeTrainingSetupBestEffort(uid, {
      'activeProgramId': draft.id,
      'customProgram': TrainingSetupLocalDataSource.encodeCustomProgram(draft),
      'completed': true,
      'skipped': false,
    });
  }

  Future<void> syncSkippedBestEffort(String uid) {
    return _mergeTrainingSetupBestEffort(uid, {'skipped': true});
  }

  Future<void> _mergeTrainingSetupBestEffort(
    String uid,
    Map<String, Object?> fields,
  ) async {
    try {
      await _firestore.collection('users').doc(uid).set({
        'trainingSetup': fields,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } on Object {
      // Best-effort cloud sync; never block onboarding when offline.
    }
  }
}
