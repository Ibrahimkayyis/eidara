import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_split.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:eidara/src/modules/training_setup/domain/services/recommended_split_resolver.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const resolver = RecommendedSplitResolver();

  group('RecommendedSplitResolver', () {
    test('maps all 1..7 weekly targets deterministically', () {
      const expected = <int, RecommendedSplitType>{
        1: RecommendedSplitType.oneDayFullBody,
        2: RecommendedSplitType.twoDayFullBody,
        3: RecommendedSplitType.threeDayFullBody,
        4: RecommendedSplitType.fourDayUpperLower,
        5: RecommendedSplitType.fiveDayUpperLowerPpl,
        6: RecommendedSplitType.sixDayPpl,
        7: RecommendedSplitType.sevenDayPplActiveRecovery,
      };

      for (final entry in expected.entries) {
        final result = resolver.resolve(
          weeklyTarget: entry.key,
          goal: TrainingGoal.bulking,
          level: ExperienceLevel.beginner,
        );
        expect(result.splitType, entry.value);
        expect(result.goal, TrainingGoal.bulking);
        expect(result.level, ExperienceLevel.beginner);
      }
    });

    test('clamps out-of-range weekly targets safely to 1..7', () {
      expect(
        resolver.resolve(weeklyTarget: 0).splitType,
        RecommendedSplitType.oneDayFullBody,
      );
      expect(
        resolver.resolve(weeklyTarget: -3).splitType,
        RecommendedSplitType.oneDayFullBody,
      );
      expect(
        resolver.resolve(weeklyTarget: 10).splitType,
        RecommendedSplitType.sevenDayPplActiveRecovery,
      );
    });
  });

  group('WeeklySchedule', () {
    test('defaultDaysForCount matches exact count and Mon–Sun order', () {
      for (var days = 1; days <= 7; days++) {
        final result = WeeklySchedule.defaultDaysForCount(days);
        expect(result.length, days);
        expect(result.toSet().length, days);
        final schedule = WeeklySchedule(
          weeklyTarget: days,
          selectedDays: result,
        );
        expect(schedule.isValid, isTrue);
      }

      expect(WeeklySchedule.defaultDaysForCount(3), const [
        TrainingWeekday.monday,
        TrainingWeekday.wednesday,
        TrainingWeekday.friday,
      ]);
    });

    test('normalizeDays deduplicates and sorts Monday through Sunday', () {
      final normalized = WeeklySchedule.normalizeDays(const [
        TrainingWeekday.sunday,
        TrainingWeekday.monday,
        TrainingWeekday.friday,
        TrainingWeekday.monday,
      ]);

      expect(normalized, const [
        TrainingWeekday.monday,
        TrainingWeekday.friday,
        TrainingWeekday.sunday,
      ]);
    });

    test('isValid detects mismatched count or out-of-range target', () {
      expect(
        const WeeklySchedule(
          weeklyTarget: 3,
          selectedDays: [TrainingWeekday.monday, TrainingWeekday.wednesday],
        ).isValid,
        isFalse,
      );
      expect(
        const WeeklySchedule(weeklyTarget: 0, selectedDays: []).isValid,
        isFalse,
      );
      expect(
        const WeeklySchedule(
          weeklyTarget: 8,
          selectedDays: TrainingWeekday.values,
        ).isValid,
        isFalse,
      );
    });
  });
}
