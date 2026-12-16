import 'dart:async';

import 'package:eidara/src/core/notifications/notification_scheduler.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/workout/domain/repositories/skeleton_diagnostics_repository.dart';
import 'package:eidara/src/modules/workout/presentation/cubit/skeleton_diagnostics_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class SkeletonDiagnosticsCubit extends Cubit<SkeletonDiagnosticsState> {
  SkeletonDiagnosticsCubit(
    this._repository,
    this._authRepository,
    this._notificationScheduler,
  ) : super(const SkeletonDiagnosticsState());

  final SkeletonDiagnosticsRepository _repository;
  final AuthRepository _authRepository;
  final NotificationScheduler _notificationScheduler;

  Timer? _uiTicker;

  String? get _uid => _authRepository.currentUser?.uid;

  void toggleShimmer() {
    emit(state.copyWith(showShimmer: !state.showShimmer));
  }

  Future<void> loadHiveSummary() async {
    final uid = _uid;
    if (uid == null) return;
    final result = await _repository.readLocalTestWorkouts(uid);
    result.when(
      success: (summary) => emit(
        state.copyWith(
          hiveRecordCount: summary.count,
          latestHiveId: summary.latestId,
        ),
      ),
      error: (failure) =>
          emit(state.copyWith(feedbackMessage: failure.message)),
    );
  }

  Future<void> saveAndFlushHiveRecord() async {
    final uid = _uid;
    if (uid == null || state.isBusy) return;
    emit(state.copyWith(isBusy: true, feedbackMessage: null));
    final result = await _repository.saveAndFlushTestWorkout(uid);
    result.when(
      success: (summary) => emit(
        state.copyWith(
          isBusy: false,
          hiveRecordCount: summary.count,
          latestHiveId: summary.latestId,
        ),
      ),
      error: (failure) =>
          emit(state.copyWith(isBusy: false, feedbackMessage: failure.message)),
    );
  }

  Future<void> writeFirestoreProbe() async {
    final uid = _uid;
    if (uid == null || state.isBusy) return;
    emit(state.copyWith(isBusy: true, feedbackMessage: null));
    final result = await _repository.writeFirestoreOfflineProbe(uid);
    result.when(
      success: (status) =>
          emit(state.copyWith(isBusy: false, firestoreStatus: status)),
      error: (failure) =>
          emit(state.copyWith(isBusy: false, feedbackMessage: failure.message)),
    );
  }

  /// Starts a timestamp-anchored rest timer (`restEndsAtUtc`) per `TR-006`.
  Future<void> startRestTimer({
    required int durationSeconds,
    required String notificationTitle,
    required String notificationBody,
  }) async {
    final endsAtUtc = DateTime.now().toUtc().add(
      Duration(seconds: durationSeconds),
    );
    final granted = await _notificationScheduler.scheduleRestTimerEnd(
      restEndsAtUtc: endsAtUtc,
      title: notificationTitle,
      body: notificationBody,
    );

    emit(
      state.copyWith(
        restEndsAtUtc: endsAtUtc,
        remainingSeconds: durationSeconds,
        notificationPermissionDenied: !granted,
      ),
    );
    _startTicker();
  }

  /// Recomputes remaining seconds from [SkeletonDiagnosticsState.restEndsAtUtc]
  /// whenever the app resumes from background or screen lock.
  void recomputeTimerFromTimestamp() {
    final endsAtUtc = state.restEndsAtUtc;
    if (endsAtUtc == null) return;
    final diff = endsAtUtc.difference(DateTime.now().toUtc()).inSeconds;
    if (diff <= 0) {
      _uiTicker?.cancel();
      emit(state.copyWith(restEndsAtUtc: null, remainingSeconds: 0));
    } else {
      emit(state.copyWith(remainingSeconds: diff));
    }
  }

  Future<void> cancelRestTimer() async {
    _uiTicker?.cancel();
    await _notificationScheduler.cancelRestTimer();
    emit(state.copyWith(restEndsAtUtc: null, remainingSeconds: 0));
  }

  Future<void> sendNonFatalCrashlytics({required String successMessage}) async {
    final result = await _repository.recordNonFatalTestError();
    result.when(
      success: (_) => emit(state.copyWith(feedbackMessage: successMessage)),
      error: (failure) =>
          emit(state.copyWith(feedbackMessage: failure.message)),
    );
  }

  void triggerTestCrash() => _repository.triggerTestCrash();

  void _startTicker() {
    _uiTicker?.cancel();
    _uiTicker = Timer.periodic(
      const Duration(seconds: 1),
      (_) => recomputeTimerFromTimestamp(),
    );
  }

  @override
  Future<void> close() {
    _uiTicker?.cancel();
    return super.close();
  }
}
