import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:equatable/equatable.dart';

/// Input parameters for finalizing training setup on `SCR-009`.
final class CompleteTrainingSetupParams extends Equatable {
  const CompleteTrainingSetupParams({
    required this.programTemplateId,
    required this.customizeRequested,
  });

  final String programTemplateId;
  final bool customizeRequested;

  @override
  List<Object?> get props => [programTemplateId, customizeRequested];
}

/// Pure Dart use case marking training setup complete and storing the selected
/// program template ID (`F5`, `UF-05`).
class CompleteTrainingSetup
    implements UseCase<void, CompleteTrainingSetupParams> {
  const CompleteTrainingSetup(this._repository);

  final TrainingSetupRepository _repository;

  @override
  Future<Result<void>> call(CompleteTrainingSetupParams params) {
    return _repository.completeSetup(
      programTemplateId: params.programTemplateId,
      customizeRequested: params.customizeRequested,
    );
  }
}
