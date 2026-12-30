import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_split.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';

/// Deterministically resolves a recovery-aware split recommendation from
/// weekly frequency, goal, and experience level (`Rules.md` §10.2).
class RecommendedSplitResolver {
  const RecommendedSplitResolver();

  RecommendedSplit resolve({
    required int weeklyTarget,
    TrainingGoal? goal,
    ExperienceLevel? level,
  }) {
    final clamped = weeklyTarget.clamp(
      WeeklySchedule.minDays,
      WeeklySchedule.maxDays,
    );
    final splitType = switch (clamped) {
      1 => RecommendedSplitType.oneDayFullBody,
      2 => RecommendedSplitType.twoDayFullBody,
      3 => RecommendedSplitType.threeDayFullBody,
      4 => RecommendedSplitType.fourDayUpperLower,
      5 => RecommendedSplitType.fiveDayUpperLowerPpl,
      6 => RecommendedSplitType.sixDayPpl,
      _ => RecommendedSplitType.sevenDayPplActiveRecovery,
    };

    return RecommendedSplit(splitType: splitType, goal: goal, level: level);
  }
}
