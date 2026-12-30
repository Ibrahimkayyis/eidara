import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'training_goal_state.freezed.dart';

@freezed
abstract class TrainingGoalState with _$TrainingGoalState {
  const factory TrainingGoalState({
    TrainingGoal? selectedGoal,
    @Default(false) bool isSubmitting,
    @Default(false) bool isCompleted,
    @Default(false) bool isSkipped,
    String? errorMessage,
  }) = _TrainingGoalState;
}
