import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/custom_program_draft.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';

/// Contract for persisting training setup selections (`F3`, `F5`, `UF-04`).
abstract interface class TrainingSetupRepository {
  Future<Result<TrainingGoal?>> loadGoal();

  Future<Result<void>> saveGoal(TrainingGoal goal);

  Future<Result<ExperienceLevel?>> loadLevel();

  Future<Result<void>> saveLevel(ExperienceLevel level);

  Future<Result<WeeklySchedule?>> loadWeeklySchedule();

  Future<Result<void>> saveWeeklySchedule(WeeklySchedule schedule);

  Future<Result<void>> completeSetup({
    required String programTemplateId,
    required bool customizeRequested,
  });

  Future<Result<CustomProgramDraft?>> loadCustomProgram();

  Future<Result<void>> saveCustomProgram(CustomProgramDraft draft);

  Future<Result<void>> skipSetup();
}
