import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';

/// Pure Dart use case skipping remaining training setup during onboarding.
class SkipTrainingSetup implements UseCase<void, NoParams> {
  const SkipTrainingSetup(this._repository);

  final TrainingSetupRepository _repository;

  @override
  Future<Result<void>> call(NoParams params) {
    return _repository.skipSetup();
  }
}
