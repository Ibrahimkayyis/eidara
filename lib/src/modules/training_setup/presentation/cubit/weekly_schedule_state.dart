import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'weekly_schedule_state.freezed.dart';

@freezed
abstract class WeeklyScheduleState with _$WeeklyScheduleState {
  const factory WeeklyScheduleState({
    @Default(WeeklySchedule.defaultDays) int weeklyTarget,
    @Default([
      TrainingWeekday.monday,
      TrainingWeekday.wednesday,
      TrainingWeekday.friday,
    ])
    List<TrainingWeekday> selectedDays,
    TrainingGoal? goal,
    ExperienceLevel? level,
    @Default(false) bool isSubmitting,
    @Default(false) bool isCompleted,
    @Default(false) bool isSkipped,
    String? errorMessage,
  }) = _WeeklyScheduleState;
}
