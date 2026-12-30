import 'dart:convert';

import 'package:eidara/src/core/error/exceptions.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/custom_program_draft.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// UID-scoped local persistence for training setup selections (`F3`, `F5`,
/// `F6`).
///
/// Updates merge into the existing JSON record so saving one step never erases
/// selections made in earlier steps.
@lazySingleton
class TrainingSetupLocalDataSource {
  const TrainingSetupLocalDataSource(this._prefs);

  final SharedPreferences _prefs;

  static String _keyForUser(String uid) => 'eidara_training_setup_$uid';

  TrainingGoal? readGoal(String uid) {
    final decoded = _readRawMap(uid);
    final goalName = decoded['goal'] as String?;
    if (goalName == null) return null;
    return TrainingGoal.values.where((e) => e.name == goalName).firstOrNull;
  }

  ExperienceLevel? readLevel(String uid) {
    final decoded = _readRawMap(uid);
    final levelName = decoded['level'] as String?;
    if (levelName == null) return null;
    return ExperienceLevel.values.where((e) => e.name == levelName).firstOrNull;
  }

  WeeklySchedule? readWeeklySchedule(String uid) {
    final decoded = _readRawMap(uid);
    final weeklyTarget = decoded['weeklyTarget'];
    final rawDays = decoded['trainingDays'];
    if (weeklyTarget is! int || rawDays is! List<dynamic>) return null;

    final parsedDays = <TrainingWeekday>[];
    for (final entry in rawDays) {
      if (entry is! String) continue;
      final match = TrainingWeekday.values
          .where((d) => d.name == entry)
          .firstOrNull;
      if (match != null) parsedDays.add(match);
    }

    final normalized = WeeklySchedule.normalizeDays(parsedDays);
    final schedule = WeeklySchedule(
      weeklyTarget: weeklyTarget,
      selectedDays: normalized,
    );
    return schedule.isValid ? schedule : null;
  }

  CustomProgramDraft? readCustomProgram(String uid) {
    final decoded = _readRawMap(uid);
    final rawProgram = decoded['customProgram'];
    if (rawProgram is! Map<String, Object?>) return null;
    return _decodeCustomProgram(rawProgram);
  }

  Future<void> writeGoal(String uid, TrainingGoal goal) {
    return _mergeFields(uid, {'goal': goal.name, 'skipped': false});
  }

  Future<void> writeLevel(String uid, ExperienceLevel level) {
    return _mergeFields(uid, {'level': level.name, 'skipped': false});
  }

  Future<void> writeWeeklySchedule(String uid, WeeklySchedule schedule) {
    return _mergeFields(uid, {
      'weeklyTarget': schedule.weeklyTarget,
      'trainingDays': schedule.selectedDays.map((d) => d.name).toList(),
      'skipped': false,
    });
  }

  Future<void> writeSetupCompleted(
    String uid, {
    required String programTemplateId,
    required bool customizeRequested,
  }) {
    return _mergeFields(uid, {
      'activeProgramTemplateId': programTemplateId,
      'customizeRequested': customizeRequested,
      'completed': true,
      'skipped': false,
    });
  }

  Future<void> writeCustomProgram(String uid, CustomProgramDraft draft) {
    return _mergeFields(uid, {
      'activeProgramId': draft.id,
      'customProgram': _encodeCustomProgram(draft),
      'completed': true,
      'skipped': false,
    });
  }

  Future<void> writeSkipped(String uid) {
    return _mergeFields(uid, {'skipped': true});
  }

  Map<String, Object?> _readRawMap(String uid) {
    final raw = _prefs.getString(_keyForUser(uid));
    if (raw == null || raw.isEmpty) return <String, Object?>{};
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, Object?>) return <String, Object?>{};
    return Map<String, Object?>.from(decoded);
  }

  Future<void> _mergeFields(String uid, Map<String, Object?> updates) async {
    final payload = _readRawMap(uid)
      ..addAll(updates)
      ..['updatedAtUtc'] = DateTime.now().toUtc().toIso8601String();
    final saved = await _prefs.setString(_keyForUser(uid), jsonEncode(payload));
    if (!saved) {
      throw const LocalStorageException(
        'Failed to save training setup locally.',
      );
    }
  }

  static Map<String, Object?> encodeCustomProgram(CustomProgramDraft draft) =>
      _encodeCustomProgram(draft);

  static Map<String, Object?> _encodeCustomProgram(CustomProgramDraft draft) {
    return {
      'id': draft.id,
      'name': draft.name,
      'sourceTemplateId': draft.sourceTemplateId,
      'sessions': draft.sessions
          .map(
            (s) => {
              'sessionLetter': s.sessionLetter,
              'weekday': s.weekday.name,
              'focusKey': s.focusKey.name,
              'customTitle': s.customTitle,
              'exercises': s.exercises
                  .map(
                    (e) => {
                      'uid': e.uid,
                      'exerciseId': e.exerciseId,
                      'name': e.name,
                      'muscleGroup': e.muscleGroup.name,
                      'equipment': e.equipment.name,
                      'isCompound': e.isCompound,
                      'sets': e.sets,
                      'repRange': e.repRange,
                      'loadKg': e.loadKg,
                      'isEstimatedLoad': e.isEstimatedLoad,
                      'restSeconds': e.restSeconds,
                    },
                  )
                  .toList(),
            },
          )
          .toList(),
    };
  }

  static CustomProgramDraft? _decodeCustomProgram(Map<String, Object?> map) {
    final id = map['id'];
    final name = map['name'];
    final rawSessions = map['sessions'];
    if (id is! String || name is! String || rawSessions is! List<dynamic>) {
      return null;
    }

    final sessions = <EditableProgramSession>[];
    for (final rawSession in rawSessions) {
      if (rawSession is! Map<String, Object?>) continue;
      final letter = rawSession['sessionLetter'];
      final weekdayName = rawSession['weekday'];
      final focusName = rawSession['focusKey'];
      final rawExercises = rawSession['exercises'];
      if (letter is! String ||
          weekdayName is! String ||
          focusName is! String ||
          rawExercises is! List<dynamic>) {
        continue;
      }
      final weekday = TrainingWeekday.values
          .where((d) => d.name == weekdayName)
          .firstOrNull;
      final focusKey = SessionFocusKey.values
          .where((f) => f.name == focusName)
          .firstOrNull;
      if (weekday == null || focusKey == null) continue;

      final exercises = <EditableProgramExercise>[];
      for (final rawEx in rawExercises) {
        if (rawEx is! Map<String, Object?>) continue;
        final uid = rawEx['uid'];
        final exerciseId = rawEx['exerciseId'];
        final exName = rawEx['name'];
        final muscleName = rawEx['muscleGroup'];
        final equipmentName = rawEx['equipment'];
        final sets = rawEx['sets'];
        final repRange = rawEx['repRange'];
        final restSeconds = rawEx['restSeconds'];
        if (uid is! String ||
            exerciseId is! String ||
            exName is! String ||
            muscleName is! String ||
            equipmentName is! String ||
            sets is! int ||
            repRange is! String ||
            restSeconds is! int) {
          continue;
        }
        final muscle = ExerciseMuscleGroup.values
            .where((m) => m.name == muscleName)
            .firstOrNull;
        final equipment = ExerciseEquipment.values
            .where((eq) => eq.name == equipmentName)
            .firstOrNull;
        if (muscle == null || equipment == null) continue;

        final rawLoad = rawEx['loadKg'];
        exercises.add(
          EditableProgramExercise(
            uid: uid,
            exerciseId: exerciseId,
            name: exName,
            muscleGroup: muscle,
            equipment: equipment,
            isCompound: rawEx['isCompound'] as bool? ?? true,
            sets: sets,
            repRange: repRange,
            loadKg: rawLoad is num ? rawLoad.toDouble() : null,
            isEstimatedLoad: rawEx['isEstimatedLoad'] as bool? ?? false,
            restSeconds: restSeconds,
          ),
        );
      }

      sessions.add(
        EditableProgramSession(
          sessionLetter: letter,
          weekday: weekday,
          focusKey: focusKey,
          customTitle: rawSession['customTitle'] as String?,
          exercises: List.unmodifiable(exercises),
        ),
      );
    }

    if (sessions.isEmpty) return null;
    return CustomProgramDraft(
      id: id,
      name: name,
      sourceTemplateId: map['sourceTemplateId'] as String?,
      sessions: List.unmodifiable(sessions),
    );
  }
}
