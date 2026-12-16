import 'package:freezed_annotation/freezed_annotation.dart';

part 'skeleton_diagnostics_state.freezed.dart';

@freezed
abstract class SkeletonDiagnosticsState with _$SkeletonDiagnosticsState {
  const factory SkeletonDiagnosticsState({
    @Default(false) bool showShimmer,
    @Default(0) int hiveRecordCount,
    String? latestHiveId,
    String? firestoreStatus,
    DateTime? restEndsAtUtc,
    @Default(0) int remainingSeconds,
    @Default(false) bool notificationPermissionDenied,
    String? feedbackMessage,
    @Default(false) bool isBusy,
  }) = _SkeletonDiagnosticsState;
}
