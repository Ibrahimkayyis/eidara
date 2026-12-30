import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:equatable/equatable.dart';

/// Read-only summary displayed on `SCR-009b · Welcome to Eidara`.
final class WelcomeSummary extends Equatable {
  const WelcomeSummary({
    this.goal,
    this.weeklyTarget = WeeklySchedule.defaultDays,
  });

  final TrainingGoal? goal;
  final int weeklyTarget;

  @override
  List<Object?> get props => [goal, weeklyTarget];
}
