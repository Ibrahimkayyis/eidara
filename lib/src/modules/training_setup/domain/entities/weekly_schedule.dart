import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:equatable/equatable.dart';

/// Weekly training target and selected training days (`F3`, `F5`, `UF-04`).
///
/// Weeks always follow Monday–Sunday calendar order (`Rules.md` §13.1).
final class WeeklySchedule extends Equatable {
  const WeeklySchedule({
    required this.weeklyTarget,
    required this.selectedDays,
  });

  factory WeeklySchedule.defaultSchedule() {
    return WeeklySchedule(
      weeklyTarget: defaultDays,
      selectedDays: defaultDaysForCount(defaultDays),
    );
  }

  static const int minDays = 1;
  static const int maxDays = 7;
  static const int defaultDays = 3;
  static const List<int> quickPresets = [2, 3, 5];

  final int weeklyTarget;
  final List<TrainingWeekday> selectedDays;

  bool get isValid =>
      weeklyTarget >= minDays &&
      weeklyTarget <= maxDays &&
      selectedDays.length == weeklyTarget;

  static List<TrainingWeekday> normalizeDays(Iterable<TrainingWeekday> days) {
    final sorted = days.toSet().toList()
      ..sort((a, b) => a.isoDay.compareTo(b.isoDay));
    return List.unmodifiable(sorted);
  }

  static List<TrainingWeekday> defaultDaysForCount(int count) {
    final clamped = count.clamp(minDays, maxDays);
    return switch (clamped) {
      1 => const [TrainingWeekday.monday],
      2 => const [TrainingWeekday.monday, TrainingWeekday.thursday],
      3 => const [
        TrainingWeekday.monday,
        TrainingWeekday.wednesday,
        TrainingWeekday.friday,
      ],
      4 => const [
        TrainingWeekday.monday,
        TrainingWeekday.tuesday,
        TrainingWeekday.thursday,
        TrainingWeekday.friday,
      ],
      5 => const [
        TrainingWeekday.monday,
        TrainingWeekday.tuesday,
        TrainingWeekday.wednesday,
        TrainingWeekday.friday,
        TrainingWeekday.saturday,
      ],
      6 => const [
        TrainingWeekday.monday,
        TrainingWeekday.tuesday,
        TrainingWeekday.wednesday,
        TrainingWeekday.thursday,
        TrainingWeekday.friday,
        TrainingWeekday.saturday,
      ],
      _ => TrainingWeekday.values,
    };
  }

  @override
  List<Object?> get props => [weeklyTarget, selectedDays];
}
