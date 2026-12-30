import 'package:eidara/src/core/usecase/usecase.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_split.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/domain/services/recommended_split_resolver.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/load_training_setup_snapshot.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/save_weekly_schedule.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/skip_training_setup.dart';
import 'package:eidara/src/modules/training_setup/presentation/cubit/weekly_schedule_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Screen-scoped Cubit for `SCR-008 · Weekly Schedule` (`F3`, `F5`, `UF-04`).
@injectable
class WeeklyScheduleCubit extends Cubit<WeeklyScheduleState> {
  WeeklyScheduleCubit(
    this._loadSnapshot,
    this._saveWeeklySchedule,
    this._skipTrainingSetup,
    this._splitResolver,
  ) : super(const WeeklyScheduleState());

  factory WeeklyScheduleCubit.fromRepository(
    TrainingSetupRepository repository,
  ) {
    return WeeklyScheduleCubit(
      LoadTrainingSetupSnapshot(repository),
      SaveWeeklySchedule(repository),
      SkipTrainingSetup(repository),
      const RecommendedSplitResolver(),
    );
  }

  final LoadTrainingSetupSnapshot _loadSnapshot;
  final SaveWeeklySchedule _saveWeeklySchedule;
  final SkipTrainingSetup _skipTrainingSetup;
  final RecommendedSplitResolver _splitResolver;

  RecommendedSplit get recommendedSplit => _splitResolver.resolve(
    weeklyTarget: state.weeklyTarget,
    goal: state.goal,
    level: state.level,
  );

  Future<void> loadInitialContext() async {
    final result = await _loadSnapshot(const NoParams());
    if (isClosed) return;

    result.when(
      success: (snapshot) {
        final savedSchedule = snapshot.weeklySchedule;
        emit(
          state.copyWith(
            goal: snapshot.goal,
            level: snapshot.level,
            weeklyTarget: savedSchedule?.weeklyTarget ?? state.weeklyTarget,
            selectedDays: savedSchedule?.selectedDays ?? state.selectedDays,
          ),
        );
      },
      error: (_) {
        // Keep defaults quietly if background context cannot be loaded.
      },
    );
  }

  void selectPreset(int days) {
    if (state.isSubmitting) return;
    final clamped = days.clamp(WeeklySchedule.minDays, WeeklySchedule.maxDays);
    emit(
      state.copyWith(
        weeklyTarget: clamped,
        selectedDays: WeeklySchedule.defaultDaysForCount(clamped),
        errorMessage: null,
      ),
    );
  }

  void incrementTarget() {
    if (state.isSubmitting || state.weeklyTarget >= WeeklySchedule.maxDays) {
      return;
    }
    selectPreset(state.weeklyTarget + 1);
  }

  void decrementTarget() {
    if (state.isSubmitting || state.weeklyTarget <= WeeklySchedule.minDays) {
      return;
    }
    selectPreset(state.weeklyTarget - 1);
  }

  void toggleDay(TrainingWeekday day) {
    if (state.isSubmitting) return;
    final updated = List<TrainingWeekday>.from(state.selectedDays);
    if (updated.contains(day)) {
      if (updated.length <= WeeklySchedule.minDays) return;
      updated.remove(day);
    } else {
      updated.add(day);
    }
    final normalized = WeeklySchedule.normalizeDays(updated);
    emit(
      state.copyWith(
        selectedDays: normalized,
        weeklyTarget: normalized.length,
        errorMessage: null,
      ),
    );
  }

  Future<void> submit() async {
    if (state.isSubmitting) return;

    emit(state.copyWith(isSubmitting: true, errorMessage: null));
    final schedule = WeeklySchedule(
      weeklyTarget: state.weeklyTarget,
      selectedDays: state.selectedDays,
    );
    final result = await _saveWeeklySchedule(schedule);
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
