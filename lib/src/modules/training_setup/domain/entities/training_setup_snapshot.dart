import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:equatable/equatable.dart';

/// Aggregated read snapshot of training setup selections made across
/// `SCR-006`–`SCR-008`.
final class TrainingSetupSnapshot extends Equatable {
  const TrainingSetupSnapshot({this.goal, this.level, this.weeklySchedule});

  final TrainingGoal? goal;
  final ExperienceLevel? level;
  final WeeklySchedule? weeklySchedule;

  @override
  List<Object?> get props => [goal, level, weeklySchedule];
}
