import 'package:eidara/src/core/error/app_failure.dart';
import 'package:eidara/src/core/result/result.dart';
import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/custom_program_draft.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';

/// Pure Dart use case validating and persisting a customized training program
/// (`F6`, `UF-06`, `SCR-013`).
class SaveCustomProgram implements UseCase<void, CustomProgramDraft> {
  const SaveCustomProgram(this._repository);

  final TrainingSetupRepository _repository;

  @override
  Future<Result<void>> call(CustomProgramDraft params) {
    if (!params.hasValidName) {
      return Future.syncValue(
        const ErrorResult(
          ValidationFailure(
            message: 'Please enter a program name.',
            code: 'empty_program_name',
          ),
        ),
      );
    }

    if (!params.hasValidSessions) {
      return Future.syncValue(
        const ErrorResult(
          ValidationFailure(
            message: 'Every session must have at least one exercise.',
            code: 'empty_session',
          ),
        ),
      );
    }

    return _repository.saveCustomProgram(params);
  }
}
