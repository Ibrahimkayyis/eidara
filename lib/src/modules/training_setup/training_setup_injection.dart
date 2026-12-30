import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/training_setup/domain/services/recommended_program_generator.dart';
import 'package:eidara/src/modules/training_setup/domain/services/recommended_split_resolver.dart';
import 'package:eidara/src/modules/training_setup/domain/services/starter_exercise_catalog.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/complete_training_setup.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/load_training_setup_snapshot.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/load_welcome_summary.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/save_custom_program.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/save_experience_level.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/save_training_goal.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/save_weekly_schedule.dart';
import 'package:eidara/src/modules/training_setup/domain/usecases/skip_training_setup.dart';
import 'package:injectable/injectable.dart';

@module
abstract class TrainingSetupInjectionModule {
  @lazySingleton
  RecommendedSplitResolver recommendedSplitResolver() =>
      const RecommendedSplitResolver();

  @lazySingleton
  RecommendedProgramGenerator recommendedProgramGenerator() =>
      const RecommendedProgramGenerator();

  @lazySingleton
  StarterExerciseCatalog starterExerciseCatalog() =>
      const StarterExerciseCatalog();

  @injectable
  LoadTrainingSetupSnapshot loadTrainingSetupSnapshot(
    TrainingSetupRepository repository,
  ) => LoadTrainingSetupSnapshot(repository);

  @injectable
  LoadWelcomeSummary loadWelcomeSummary(TrainingSetupRepository repository) =>
      LoadWelcomeSummary(repository);

  @injectable
  SaveTrainingGoal saveTrainingGoal(TrainingSetupRepository repository) =>
      SaveTrainingGoal(repository);

  @injectable
  SaveExperienceLevel saveExperienceLevel(TrainingSetupRepository repository) =>
      SaveExperienceLevel(repository);

  @injectable
  SaveWeeklySchedule saveWeeklySchedule(TrainingSetupRepository repository) =>
      SaveWeeklySchedule(repository);

  @injectable
  CompleteTrainingSetup completeTrainingSetup(
    TrainingSetupRepository repository,
  ) => CompleteTrainingSetup(repository);

  @injectable
  SaveCustomProgram saveCustomProgram(TrainingSetupRepository repository) =>
      SaveCustomProgram(repository);

  @injectable
  SkipTrainingSetup skipTrainingSetup(TrainingSetupRepository repository) =>
      SkipTrainingSetup(repository);
}
