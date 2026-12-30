import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'experience_level_state.freezed.dart';

@freezed
abstract class ExperienceLevelState with _$ExperienceLevelState {
  const factory ExperienceLevelState({
    ExperienceLevel? selectedLevel,
    @Default(false) bool isSubmitting,
    @Default(false) bool isCompleted,
    @Default(false) bool isSkipped,
    String? errorMessage,
  }) = _ExperienceLevelState;
}
