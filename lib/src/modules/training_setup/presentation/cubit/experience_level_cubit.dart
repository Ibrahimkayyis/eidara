import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/save_experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/skip_training_setup.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/experience_level_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Screen-scoped Cubit for `SCR-007 · Experience Level` (`F3`, `F5`, `UF-04`).
@injectable
class ExperienceLevelCubit extends Cubit<ExperienceLevelState> {
  ExperienceLevelCubit(this._saveExperienceLevel, this._skipTrainingSetup)
    : super(const ExperienceLevelState());

  factory ExperienceLevelCubit.fromRepository(
    TrainingSetupRepository repository,
  ) {
    return ExperienceLevelCubit(
      SaveExperienceLevel(repository),
      SkipTrainingSetup(repository),
    );
  }

  final SaveExperienceLevel _saveExperienceLevel;
  final SkipTrainingSetup _skipTrainingSetup;

  void selectLevel(ExperienceLevel level) {
    if (state.isSubmitting) return;
    emit(state.copyWith(selectedLevel: level, errorMessage: null));
  }

  Future<void> submit() async {
    final level = state.selectedLevel;
    if (state.isSubmitting || level == null) return;

    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    final result = await _saveExperienceLevel(level);
    if (isClosed) return;

    result.when(
      success: (_) =>
          emit(state.copyWith(isSubmitting: false, isCompleted: true)),
      error: (failure) => emit(
        state.copyWith(isSubmitting: false, errorMessage: failure.message),
      ),
    );
  }

  Future<void> skip() async {
    if (state.isSubmitting) return;

    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    final result = await _skipTrainingSetup(const NoParams());
    if (isClosed) return;

    result.when(
      success: (_) =>
          emit(state.copyWith(isSubmitting: false, isSkipped: true)),
      error: (failure) => emit(
        state.copyWith(isSubmitting: false, errorMessage: failure.message),
      ),
    );
  }

  void resetNavigationFlags() {
    if (state.isCompleted || state.isSkipped) {
      emit(state.copyWith(isCompleted: false, isSkipped: false));
    }
  }
}
