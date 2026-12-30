import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';

/// Pure Dart use case saving the selected training goal (`F3`, `SCR-006`).
class SaveTrainingGoal implements UseCase<void, TrainingGoal> {
  const SaveTrainingGoal(this._repository);

  final TrainingSetupRepository _repository;

  @override
  Future<Result<void>> call(TrainingGoal params) {
    return _repository.saveGoal(params);
  }
}
