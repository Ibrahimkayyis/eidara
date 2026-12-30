import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:equatable/equatable.dart';

/// Deterministic recommended split categories for 1–7 training days/week
/// (`Rules.md` §10.2).
enum RecommendedSplitType {
  oneDayFullBody,
  twoDayFullBody,
  threeDayFullBody,
  fourDayUpperLower,
  fiveDayUpperLowerPpl,
  sixDayPpl,
  sevenDayPplActiveRecovery,
}

/// Pure-Dart recommendation summary displayed on `SCR-008 · Weekly Schedule`.
final class RecommendedSplit extends Equatable {
  const RecommendedSplit({required this.splitType, this.goal, this.level});

  final RecommendedSplitType splitType;
  final TrainingGoal? goal;
  final ExperienceLevel? level;

  @override
  List<Object?> get props => [splitType, goal, level];
}
