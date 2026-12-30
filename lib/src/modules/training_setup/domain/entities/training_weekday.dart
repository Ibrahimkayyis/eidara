/// ISO-8601 weekday (Monday = 1 through Sunday = 7) for weekly consistency
/// tracking (`Rules.md` §4.3 & §13.1).
enum TrainingWeekday {
  monday(1),
  tuesday(2),
  wednesday(3),
  thursday(4),
  friday(5),
  saturday(6),
  sunday(7);

  TrainingWeekday(this.isoDay);

  final int isoDay;
}
