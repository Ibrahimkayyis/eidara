import 'package:eidara/src/modules/training_setup/domain/entities/custom_program_draft.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'program_builder_state.freezed.dart';

@freezed
abstract class ProgramBuilderState with _$ProgramBuilderState {
  const factory ProgramBuilderState({
    required CustomProgramDraft draft,
    @Default(0) int selectedSessionIndex,
    @Default(false) bool isEditingName,
    @Default(false) bool isSubmitting,
    @Default(false) bool isSaved,
    String? errorMessage,
  }) = _ProgramBuilderState;
}
