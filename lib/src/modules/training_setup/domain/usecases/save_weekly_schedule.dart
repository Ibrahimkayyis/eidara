import 'package:eidara/src/core/error/app_failure.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';

/// Pure Dart use case validating and saving the weekly schedule (`F3`, `F5`,
/// `SCR-008`).
class SaveWeeklySchedule implements UseCase<void, WeeklySchedule> {
  const SaveWeeklySchedule(this._repository);

  final TrainingSetupRepository _repository;

  @override
  Future<Result<void>> call(WeeklySchedule params) {
    final normalized = WeeklySchedule(
      weeklyTarget: params.weeklyTarget,
      selectedDays: WeeklySchedule.normalizeDays(params.selectedDays),
    );

    if (!normalized.isValid) {
      return Future.syncValue(
        const ErrorResult(
          ValidationFailure(
            message:
                'Weekly schedule must select between 1 and 7 training days.',
          ),
        ),
      );
    }

    return _repository.saveWeeklySchedule(normalized);
  }
}
