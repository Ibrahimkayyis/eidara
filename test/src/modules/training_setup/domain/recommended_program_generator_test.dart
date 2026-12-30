import 'package:eidara/src/modules/training_setup/domain/entities/experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/recommended_program.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_setup_snapshot.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/training_weekday.dart';
import 'package:eidara/src/modules/training_setup/domain/entities/weekly_schedule.dart';
import 'package:eidara/src/modules/training_setup/domain/services/recommended_program_generator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const generator = RecommendedProgramGenerator();

  group('RecommendedProgramGenerator', () {
    test(
      'generates exact 3-day beginner bulking preview matching SCR-009 & sheet',
      () {
        final program = generator.generate(const TrainingSetupSnapshot());

        expect(program.templateId, 'bulking_beginner_3d');
        expect(program.titleKey, ProgramTitleKey.fullBodyFoundation);
        expect(program.goal, TrainingGoal.bulking);
        expect(program.level, ExperienceLevel.beginner);
        expect(program.weeklyTarget, 3);
        expect(program.sessions.length, 3);

        final sessionA = program.sessions[0];
        expect(sessionA.sessionLetter, 'A');
        expect(sessionA.weekday, TrainingWeekday.monday);
        expect(sessionA.focusKey, SessionFocusKey.fullBodySquatPush);
        expect(sessionA.restSeconds, 90);
        expect(sessionA.totalSets, 15);
        expect(sessionA.estimatedDurationMinutes, 50);
        expect(sessionA.exercises.take(3).map((e) => e.name).toList(), [
          'Barbell Back Squat',
          'Flat Barbell Bench Press',
          'Wide-Grip Lat Pulldown',
        ]);
        expect(sessionA.exercises.first.muscleGroup, ExerciseMuscleGroup.quads);
        expect(sessionA.exercises.first.equipment, ExerciseEquipment.barbell);
        expect(sessionA.exercises.first.estimatedLoadKg, 40);
        expect(sessionA.exercises.first.isEstimatedLoad, isTrue);
        expect(sessionA.exercises[2].restSeconds, 75);
        expect(sessionA.exercises[3].restSeconds, 60);
        expect(sessionA.exercises[4].restSeconds, 60);
        expect(sessionA.exercises.length, 5);

        expect(program.sessions[1].sessionLetter, 'B');
        expect(program.sessions[1].weekday, TrainingWeekday.wednesday);
        expect(
          program.sessions[1].exercises.take(3).map((e) => e.name).toList(),
          ['Romanian Deadlift', 'Overhead Press', 'Cable Row'],
        );

        expect(program.sessions[2].sessionLetter, 'C');
        expect(program.sessions[2].weekday, TrainingWeekday.friday);
        expect(
          program.sessions[2].exercises.take(3).map((e) => e.name).toList(),
          ['Leg Press', 'Incline DB Press', 'Seated Row'],
        );
      },
    );

    test('distinguishes bulking and cutting templates', () {
      final bulking = generator.generate(
        const TrainingSetupSnapshot(
          goal: TrainingGoal.bulking,
          level: ExperienceLevel.intermediate,
        ),
      );
      final cutting = generator.generate(
        const TrainingSetupSnapshot(
          goal: TrainingGoal.cutting,
          level: ExperienceLevel.intermediate,
        ),
      );

      expect(bulking.templateId, isNot(cutting.templateId));
      expect(
        bulking.sessions.first.restSeconds,
        greaterThan(cutting.sessions.first.restSeconds),
      );
      expect(
        bulking.sessions.first.exercises.first.repRange,
        isNot(cutting.sessions.first.exercises.first.repRange),
      );
    });

    test('generates valid sessions for 1..7 days including active recovery on day 7', () {
      for (var days = 1; days <= 7; days++) {
        final schedule = WeeklySchedule(
          weeklyTarget: days,
          selectedDays: WeeklySchedule.defaultDaysForCount(days),
        );
        final program = generator.generate(
          TrainingSetupSnapshot(
            goal: TrainingGoal.bulking,
            level: ExperienceLevel.beginner,
            weeklySchedule: schedule,
          ),
        );

        expect(program.weeklyTarget, days);
        expect(program.sessions.length, days);
        for (var i = 0; i < days; i++) {
          expect(program.sessions[i].weekday, schedule.selectedDays[i]);
          expect(program.sessions[i].exercises, isNotEmpty);
        }

        if (days == 7) {
          expect(
            program.sessions.last.focusKey,
            SessionFocusKey.activeRecovery,
          );
          expect(program.titleKey, ProgramTitleKey.pplActiveRecovery);
        }
      }
    });

    test('scales compound set counts for intermediate and advanced', () {
      final beginner = generator.generate(
        const TrainingSetupSnapshot(level: ExperienceLevel.beginner),
      );
      final intermediate = generator.generate(
        const TrainingSetupSnapshot(level: ExperienceLevel.intermediate),
      );
      final advanced = generator.generate(
        const TrainingSetupSnapshot(level: ExperienceLevel.advanced),
      );

      expect(beginner.sessions.first.exercises.first.sets, 3);
      expect(intermediate.sessions.first.exercises.first.sets, 4);
      expect(advanced.sessions.first.exercises.first.sets, 4);
      expect(advanced.sessions.first.exercises[2].sets, 4);
    });
  });
}
