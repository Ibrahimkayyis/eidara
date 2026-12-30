import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_setup_snapshot.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/domain/services/recommended_program_generator.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/complete_training_setup.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/load_training_setup_snapshot.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/skip_training_setup.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/program_preview_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Screen-scoped Cubit for `SCR-009 · Program Preview` (`F5`, `UF-05`).
@injectable
class ProgramPreviewCubit extends Cubit<ProgramPreviewState> {
  ProgramPreviewCubit(
    this._loadSnapshot,
    this._completeSetup,
    this._skipTrainingSetup,
    this._generator,
  ) : super(
        ProgramPreviewState(
          program: _generator.generate(const TrainingSetupSnapshot()),
        ),
      );

  factory ProgramPreviewCubit.fromRepository(
    TrainingSetupRepository repository,
  ) {
    return ProgramPreviewCubit(
      LoadTrainingSetupSnapshot(repository),
      CompleteTrainingSetup(repository),
      SkipTrainingSetup(repository),
      const RecommendedProgramGenerator(),
    );
  }

  final LoadTrainingSetupSnapshot _loadSnapshot;
  final CompleteTrainingSetup _completeSetup;
  final SkipTrainingSetup _skipTrainingSetup;
  final RecommendedProgramGenerator _generator;

  Future<void> loadPreview() async {
    final result = await _loadSnapshot(const NoParams());
    if (isClosed) return;

    result.when(
      success: (snapshot) {
        emit(state.copyWith(program: _generator.generate(snapshot)));
      },
      error: (_) {
        // Keep the deterministic default program quietly if background read fails.
      },
    );
  }

  Future<void> startProgram() => _finalize(
    customizeRequested: false,
    successOutcome: ProgramPreviewOutcome.started,
    sessionIndex: 0,
  );

  Future<void> customizePlan({int sessionIndex = 0}) => _finalize(
    customizeRequested: true,
    successOutcome: ProgramPreviewOutcome.customize,
    sessionIndex: sessionIndex,
  );

  Future<void> skip() async {
    if (state.isSubmitting) return;

    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    final result = await _skipTrainingSetup(const NoParams());
    if (isClosed) return;

    result.when(
      success: (_) => emit(
        state.copyWith(
          isSubmitting: false,
          outcome: ProgramPreviewOutcome.skipped,
        ),
      ),
      error: (failure) => emit(
        state.copyWith(isSubmitting: false, errorMessage: failure.message),
      ),
    );
  }

  Future<void> _finalize({
    required bool customizeRequested,
    required ProgramPreviewOutcome successOutcome,
    required int sessionIndex,
  }) async {
    if (state.isSubmitting) return;

    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    final result = await _completeSetup(
      CompleteTrainingSetupParams(
        programTemplateId: state.program.templateId,
        customizeRequested: customizeRequested,
      ),
    );
    if (isClosed) return;

    result.when(
      success: (_) => emit(
        state.copyWith(
          isSubmitting: false,
          customizeSessionIndex: sessionIndex,
          outcome: successOutcome,
        ),
      ),
      error: (failure) => emit(
        state.copyWith(isSubmitting: false, errorMessage: failure.message),
      ),
    );
  }

  void resetNavigationFlags() {
    if (state.outcome != null) {
      emit(state.copyWith(outcome: null));
    }
  }
}
