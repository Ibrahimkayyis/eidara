import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'welcome_state.freezed.dart';

@freezed
abstract class WelcomeState with _$WelcomeState {
  const factory WelcomeState({
    TrainingGoal? goal,
    @Default(WeeklySchedule.defaultDays) int weeklyTarget,
    @Default(true) bool isLoading,
  }) = _WelcomeState;
}
