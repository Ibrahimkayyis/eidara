import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'program_preview_state.freezed.dart';

enum ProgramPreviewOutcome { started, customize, skipped }

@freezed
abstract class ProgramPreviewState with _$ProgramPreviewState {
  const factory ProgramPreviewState({
    required RecommendedProgram program,
    @Default(0) int customizeSessionIndex,
    @Default(false) bool isSubmitting,
    ProgramPreviewOutcome? outcome,
    String? errorMessage,
  }) = _ProgramPreviewState;
}
