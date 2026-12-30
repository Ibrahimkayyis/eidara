import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/save_training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/skip_training_setup.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/training_goal_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Screen-scoped Cubit for `SCR-006 · Goal` (`F3`, `UF-04`).
@injectable
class TrainingGoalCubit extends Cubit<TrainingGoalState> {
  TrainingGoalCubit(this._saveTrainingGoal, this._skipTrainingSetup)
    : super(const TrainingGoalState());

  factory TrainingGoalCubit.fromRepository(TrainingSetupRepository repository) {
    return TrainingGoalCubit(
      SaveTrainingGoal(repository),
      SkipTrainingSetup(repository),
    );
  }

  final SaveTrainingGoal _saveTrainingGoal;
  final SkipTrainingSetup _skipTrainingSetup;

  void selectGoal(TrainingGoal goal) {
    if (state.isSubmitting) return;
    emit(state.copyWith(selectedGoal: goal, errorMessage: null));
  }

  Future<void> submit() async {
    final goal = state.selectedGoal;
    if (state.isSubmitting || goal == null) return;

    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    final result = await _saveTrainingGoal(goal);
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
