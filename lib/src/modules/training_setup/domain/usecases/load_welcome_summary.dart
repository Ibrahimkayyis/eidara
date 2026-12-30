import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/welcome_summary.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';

/// Pure Dart use case loading the goal and weekly target summary for
/// `SCR-009b · Welcome to Eidara`.
///
/// Prefers the saved custom program session count over the weekly schedule
/// target when a user customized their plan in `SCR-013`.
class LoadWelcomeSummary implements UseCase<WelcomeSummary, NoParams> {
  const LoadWelcomeSummary(this._repository);

  final TrainingSetupRepository _repository;

  @override
  Future<Result<WelcomeSummary>> call(NoParams params) async {
    final goalResult = await _repository.loadGoal();
    final TrainingGoal? goal;
    switch (goalResult) {
      case Success(:final data):
        goal = data;
      case ErrorResult(:final failure):
        return ErrorResult(failure);
    }

    var weeklyTarget = WeeklySchedule.defaultDays;
    var hasCustomTarget = false;

    final customProgramResult = await _repository.loadCustomProgram();
    if (customProgramResult case Success(:final data)) {
      if (data != null && data.sessions.isNotEmpty) {
        weeklyTarget = data.sessions.length;
        hasCustomTarget = true;
      }
    }

    if (!hasCustomTarget) {
      final scheduleResult = await _repository.loadWeeklySchedule();
      if (scheduleResult case Success(:final data)) {
        weeklyTarget = data?.weeklyTarget ?? WeeklySchedule.defaultDays;
      }
    }

    return Success(WelcomeSummary(goal: goal, weeklyTarget: weeklyTarget));
  }
}
