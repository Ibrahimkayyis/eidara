import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/load_welcome_summary.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/welcome_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Screen-scoped Cubit for `SCR-009b · Welcome to Eidara`.
@injectable
class WelcomeCubit extends Cubit<WelcomeState> {
  WelcomeCubit(this._loadWelcomeSummary) : super(const WelcomeState());

  factory WelcomeCubit.fromRepository(TrainingSetupRepository repository) {
    return WelcomeCubit(LoadWelcomeSummary(repository));
  }

  final LoadWelcomeSummary _loadWelcomeSummary;

  Future<void> loadSummary() async {
    final result = await _loadWelcomeSummary(const NoParams());
    if (isClosed) return;

    result.when(
      success: (summary) => emit(
        state.copyWith(
          goal: summary.goal,
          weeklyTarget: summary.weeklyTarget,
          isLoading: false,
        ),
      ),
      error: (_) => emit(state.copyWith(isLoading: false)),
    );
  }
}
