import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';

/// Pure Dart use case saving the selected experience level (`F5`, `SCR-007`).
class SaveExperienceLevel implements UseCase<void, ExperienceLevel> {
  const SaveExperienceLevel(this._repository);

  final TrainingSetupRepository _repository;

  @override
  Future<Result<void>> call(ExperienceLevel params) {
    return _repository.saveLevel(params);
  }
}
