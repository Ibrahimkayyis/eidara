import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_setup_snapshot.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';

/// Pure Dart use case loading goal, level, and weekly schedule context for
/// `SCR-008 · Weekly Schedule`.
class LoadTrainingSetupSnapshot
    implements UseCase<TrainingSetupSnapshot, NoParams> {
  const LoadTrainingSetupSnapshot(this._repository);

  final TrainingSetupRepository _repository;

  @override
  Future<Result<TrainingSetupSnapshot>> call(NoParams params) async {
    final goalResult = await _repository.loadGoal();
    final TrainingGoal? goal;
    switch (goalResult) {
      case Success(:final data):
        goal = data;
      case ErrorResult(:final failure):
        return ErrorResult(failure);
    }

    final levelResult = await _repository.loadLevel();
    final ExperienceLevel? level;
    switch (levelResult) {
      case Success(:final data):
        level = data;
      case ErrorResult(:final failure):
        return ErrorResult(failure);
    }

    final scheduleResult = await _repository.loadWeeklySchedule();
    final WeeklySchedule? weeklySchedule;
    switch (scheduleResult) {
      case Success(:final data):
        weeklySchedule = data;
      case ErrorResult(:final failure):
        return ErrorResult(failure);
    }

    return Success(
      TrainingSetupSnapshot(
        goal: goal,
        level: level,
        weeklySchedule: weeklySchedule,
      ),
    );
  }
}
