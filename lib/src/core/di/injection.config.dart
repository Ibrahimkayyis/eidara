// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:eidara/src/core/di/core_module.dart' as _i158;
import 'package:eidara/src/core/notifications/local_notification_service.dart'
    as _i849;
import 'package:eidara/src/core/notifications/notification_scheduler.dart'
    as _i983;
import 'package:eidara/src/core/router/app_router.dart' as _i655;
import 'package:eidara/src/core/router/guards/auth_guard.dart' as _i106;
import 'package:eidara/src/core/storage/preferences/preferences_service.dart'
    as _i262;
import 'package:eidara/src/core/utils/id_generator.dart' as _i1;
import 'package:eidara/src/modules/auth/auth_injection.dart' as _i338;
import 'package:eidara/src/modules/auth/data/datasources/firebase_auth_datasource.dart'
    as _i669;
import 'package:eidara/src/modules/auth/data/repositories/auth_repository_impl.dart'
    as _i180;
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart'
    as _i547;
import 'package:eidara/src/modules/auth/domain/usecases/check_auth_session.dart'
    as _i799;
import 'package:eidara/src/modules/auth/domain/usecases/register_with_email.dart'
    as _i512;
import 'package:eidara/src/modules/auth/domain/usecases/send_password_reset_email.dart'
    as _i206;
import 'package:eidara/src/modules/auth/domain/usecases/sign_in_with_apple.dart'
    as _i384;
import 'package:eidara/src/modules/auth/domain/usecases/sign_in_with_email.dart'
    as _i366;
import 'package:eidara/src/modules/auth/domain/usecases/sign_in_with_google.dart'
    as _i854;
import 'package:eidara/src/modules/auth/domain/usecases/sign_out.dart'
    as _i1000;
import 'package:eidara/src/modules/auth/presentation/cubit/auth_cubit.dart'
    as _i271;
import 'package:eidara/src/modules/auth/presentation/cubit/reset_password_cubit.dart'
    as _i627;
import 'package:eidara/src/modules/auth/presentation/cubit/splash_cubit.dart'
    as _i24;
import 'package:eidara/src/modules/onboarding/data/datasources/onboarding_profile_local_datasource.dart'
    as _i449;
import 'package:eidara/src/modules/onboarding/data/datasources/onboarding_profile_remote_datasource.dart'
    as _i663;
import 'package:eidara/src/modules/onboarding/data/repositories/onboarding_profile_repository_impl.dart'
    as _i989;
import 'package:eidara/src/modules/onboarding/domain/repositories/onboarding_profile_repository.dart'
    as _i810;
import 'package:eidara/src/modules/onboarding/domain/usecases/save_onboarding_profile.dart'
    as _i821;
import 'package:eidara/src/modules/onboarding/domain/usecases/skip_onboarding_profile.dart'
    as _i501;
import 'package:eidara/src/modules/onboarding/onboarding_injection.dart'
    as _i678;
import 'package:eidara/src/modules/onboarding/presentation/cubit/onboarding_profile_cubit.dart'
    as _i705;
import 'package:eidara/src/modules/training_setup/data/datasources/training_setup_local_datasource.dart'
    as _i438;
import 'package:eidara/src/modules/training_setup/data/datasources/training_setup_remote_datasource.dart'
    as _i92;
import 'package:eidara/src/modules/training_setup/data/repositories/training_setup_repository_impl.dart'
    as _i861;
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart'
    as _i314;
import 'package:eidara/src/modules/training_setup/domain/services/recommended_program_generator.dart'
    as _i362;
import 'package:eidara/src/modules/training_setup/domain/services/recommended_split_resolver.dart'
    as _i431;
import 'package:eidara/src/modules/training_setup/domain/services/starter_exercise_catalog.dart'
    as _i5;
import 'package:eidara/src/modules/training_setup/domain/usecases/complete_training_setup.dart'
    as _i402;
import 'package:eidara/src/modules/training_setup/domain/usecases/load_training_setup_snapshot.dart'
    as _i328;
import 'package:eidara/src/modules/training_setup/domain/usecases/load_welcome_summary.dart'
    as _i612;
import 'package:eidara/src/modules/training_setup/domain/usecases/save_custom_program.dart'
    as _i601;
import 'package:eidara/src/modules/training_setup/domain/usecases/save_experience_level.dart'
    as _i703;
import 'package:eidara/src/modules/training_setup/domain/usecases/save_training_goal.dart'
    as _i680;
import 'package:eidara/src/modules/training_setup/domain/usecases/save_weekly_schedule.dart'
    as _i102;
import 'package:eidara/src/modules/training_setup/domain/usecases/skip_training_setup.dart'
    as _i617;
import 'package:eidara/src/modules/training_setup/presentation/cubit/exercise_catalog_picker_cubit.dart'
    as _i711;
import 'package:eidara/src/modules/training_setup/presentation/cubit/experience_level_cubit.dart'
    as _i930;
import 'package:eidara/src/modules/training_setup/presentation/cubit/program_builder_cubit.dart'
    as _i689;
import 'package:eidara/src/modules/training_setup/presentation/cubit/program_preview_cubit.dart'
    as _i296;
import 'package:eidara/src/modules/training_setup/presentation/cubit/training_goal_cubit.dart'
    as _i7;
import 'package:eidara/src/modules/training_setup/presentation/cubit/weekly_schedule_cubit.dart'
    as _i685;
import 'package:eidara/src/modules/training_setup/presentation/cubit/welcome_cubit.dart'
    as _i846;
import 'package:eidara/src/modules/training_setup/training_setup_injection.dart'
    as _i93;
import 'package:eidara/src/modules/workout/data/repositories/skeleton_diagnostics_repository_impl.dart'
    as _i424;
import 'package:eidara/src/modules/workout/domain/repositories/skeleton_diagnostics_repository.dart'
    as _i365;
import 'package:eidara/src/modules/workout/presentation/cubit/skeleton_diagnostics_cubit.dart'
    as _i186;
import 'package:eidara/src/shared/cubits/app_settings_cubit.dart' as _i662;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:firebase_crashlytics/firebase_crashlytics.dart' as _i141;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final coreModule = _$CoreModule();
    final trainingSetupInjectionModule = _$TrainingSetupInjectionModule();
    final authInjectionModule = _$AuthInjectionModule();
    final onboardingInjectionModule = _$OnboardingInjectionModule();
    await gh.singletonAsync<_i460.SharedPreferences>(
      () => coreModule.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i59.FirebaseAuth>(() => coreModule.firebaseAuth);
    gh.lazySingleton<_i974.FirebaseFirestore>(() => coreModule.firestore);
    gh.lazySingleton<_i141.FirebaseCrashlytics>(() => coreModule.crashlytics);
    gh.lazySingleton<_i849.LocalNotificationService>(
      () => _i849.LocalNotificationService(),
    );
    gh.lazySingleton<_i431.RecommendedSplitResolver>(
      () => trainingSetupInjectionModule.recommendedSplitResolver(),
    );
    gh.lazySingleton<_i362.RecommendedProgramGenerator>(
      () => trainingSetupInjectionModule.recommendedProgramGenerator(),
    );
    gh.lazySingleton<_i5.StarterExerciseCatalog>(
      () => trainingSetupInjectionModule.starterExerciseCatalog(),
    );
    gh.factory<_i711.ExerciseCatalogPickerCubit>(
      () => _i711.ExerciseCatalogPickerCubit(gh<_i5.StarterExerciseCatalog>()),
    );
    gh.lazySingleton<_i669.FirebaseAuthDataSource>(
      () => _i669.FirebaseAuthDataSource(
        gh<_i59.FirebaseAuth>(),
        gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.lazySingleton<_i1.IdGenerator>(() => const _i1.UuidGenerator());
    gh.lazySingleton<_i547.AuthRepository>(
      () => _i180.AuthRepositoryImpl(gh<_i669.FirebaseAuthDataSource>()),
    );
    gh.lazySingleton<_i365.SkeletonDiagnosticsRepository>(
      () => _i424.SkeletonDiagnosticsRepositoryImpl(
        gh<_i974.FirebaseFirestore>(),
        gh<_i141.FirebaseCrashlytics>(),
        gh<_i1.IdGenerator>(),
      ),
    );
    gh.lazySingleton<_i983.NotificationScheduler>(
      () => _i983.NotificationScheduler(gh<_i849.LocalNotificationService>()),
    );
    gh.lazySingleton<_i262.PreferencesService>(
      () => _i262.PreferencesService(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i449.OnboardingProfileLocalDataSource>(
      () =>
          _i449.OnboardingProfileLocalDataSource(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i438.TrainingSetupLocalDataSource>(
      () => _i438.TrainingSetupLocalDataSource(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i186.SkeletonDiagnosticsCubit>(
      () => _i186.SkeletonDiagnosticsCubit(
        gh<_i365.SkeletonDiagnosticsRepository>(),
        gh<_i547.AuthRepository>(),
        gh<_i983.NotificationScheduler>(),
      ),
    );
    gh.lazySingleton<_i106.AuthGuard>(
      () => _i106.AuthGuard(gh<_i547.AuthRepository>()),
    );
    gh.lazySingleton<_i663.OnboardingProfileRemoteDataSource>(
      () => _i663.OnboardingProfileRemoteDataSource(
        gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.lazySingleton<_i92.TrainingSetupRemoteDataSource>(
      () => _i92.TrainingSetupRemoteDataSource(gh<_i974.FirebaseFirestore>()),
    );
    gh.lazySingleton<_i655.AppRouter>(
      () => _i655.AppRouter(gh<_i106.AuthGuard>()),
    );
    gh.factory<_i799.CheckAuthSession>(
      () => authInjectionModule.checkAuthSession(gh<_i547.AuthRepository>()),
    );
    gh.factory<_i366.SignInWithEmail>(
      () => authInjectionModule.signInWithEmail(gh<_i547.AuthRepository>()),
    );
    gh.factory<_i512.RegisterWithEmail>(
      () => authInjectionModule.registerWithEmail(gh<_i547.AuthRepository>()),
    );
    gh.factory<_i854.SignInWithGoogle>(
      () => authInjectionModule.signInWithGoogle(gh<_i547.AuthRepository>()),
    );
    gh.factory<_i384.SignInWithApple>(
      () => authInjectionModule.signInWithApple(gh<_i547.AuthRepository>()),
    );
    gh.factory<_i206.SendPasswordResetEmail>(
      () => authInjectionModule.sendPasswordResetEmail(
        gh<_i547.AuthRepository>(),
      ),
    );
    gh.factory<_i1000.SignOut>(
      () => authInjectionModule.signOut(gh<_i547.AuthRepository>()),
    );
    gh.lazySingleton<_i662.AppSettingsCubit>(
      () => _i662.AppSettingsCubit(gh<_i262.PreferencesService>()),
    );
    gh.lazySingleton<_i810.OnboardingProfileRepository>(
      () => _i989.OnboardingProfileRepositoryImpl(
        gh<_i547.AuthRepository>(),
        gh<_i449.OnboardingProfileLocalDataSource>(),
        gh<_i663.OnboardingProfileRemoteDataSource>(),
      ),
    );
    gh.factory<_i24.SplashCubit>(
      () => _i24.SplashCubit(gh<_i799.CheckAuthSession>()),
    );
    gh.factory<_i627.ResetPasswordCubit>(
      () => _i627.ResetPasswordCubit(gh<_i206.SendPasswordResetEmail>()),
    );
    gh.lazySingleton<_i314.TrainingSetupRepository>(
      () => _i861.TrainingSetupRepositoryImpl(
        gh<_i547.AuthRepository>(),
        gh<_i438.TrainingSetupLocalDataSource>(),
        gh<_i92.TrainingSetupRemoteDataSource>(),
      ),
    );
    gh.factory<_i821.SaveOnboardingProfile>(
      () => onboardingInjectionModule.saveOnboardingProfile(
        gh<_i810.OnboardingProfileRepository>(),
      ),
    );
    gh.factory<_i501.SkipOnboardingProfile>(
      () => onboardingInjectionModule.skipOnboardingProfile(
        gh<_i810.OnboardingProfileRepository>(),
      ),
    );
    gh.factory<_i328.LoadTrainingSetupSnapshot>(
      () => trainingSetupInjectionModule.loadTrainingSetupSnapshot(
        gh<_i314.TrainingSetupRepository>(),
      ),
    );
    gh.factory<_i612.LoadWelcomeSummary>(
      () => trainingSetupInjectionModule.loadWelcomeSummary(
        gh<_i314.TrainingSetupRepository>(),
      ),
    );
    gh.factory<_i680.SaveTrainingGoal>(
      () => trainingSetupInjectionModule.saveTrainingGoal(
        gh<_i314.TrainingSetupRepository>(),
      ),
    );
    gh.factory<_i703.SaveExperienceLevel>(
      () => trainingSetupInjectionModule.saveExperienceLevel(
        gh<_i314.TrainingSetupRepository>(),
      ),
    );
    gh.factory<_i102.SaveWeeklySchedule>(
      () => trainingSetupInjectionModule.saveWeeklySchedule(
        gh<_i314.TrainingSetupRepository>(),
      ),
    );
    gh.factory<_i402.CompleteTrainingSetup>(
      () => trainingSetupInjectionModule.completeTrainingSetup(
        gh<_i314.TrainingSetupRepository>(),
      ),
    );
    gh.factory<_i601.SaveCustomProgram>(
      () => trainingSetupInjectionModule.saveCustomProgram(
        gh<_i314.TrainingSetupRepository>(),
      ),
    );
    gh.factory<_i617.SkipTrainingSetup>(
      () => trainingSetupInjectionModule.skipTrainingSetup(
        gh<_i314.TrainingSetupRepository>(),
      ),
    );
    gh.factory<_i271.AuthCubit>(
      () => _i271.AuthCubit(
        gh<_i799.CheckAuthSession>(),
        gh<_i366.SignInWithEmail>(),
        gh<_i512.RegisterWithEmail>(),
        gh<_i854.SignInWithGoogle>(),
        gh<_i384.SignInWithApple>(),
        gh<_i1000.SignOut>(),
      ),
    );
    gh.factory<_i705.OnboardingProfileCubit>(
      () => _i705.OnboardingProfileCubit(
        gh<_i821.SaveOnboardingProfile>(),
        gh<_i501.SkipOnboardingProfile>(),
      ),
    );
    gh.factory<_i685.WeeklyScheduleCubit>(
      () => _i685.WeeklyScheduleCubit(
        gh<_i328.LoadTrainingSetupSnapshot>(),
        gh<_i102.SaveWeeklySchedule>(),
        gh<_i617.SkipTrainingSetup>(),
        gh<_i431.RecommendedSplitResolver>(),
      ),
    );
    gh.factory<_i7.TrainingGoalCubit>(
      () => _i7.TrainingGoalCubit(
        gh<_i680.SaveTrainingGoal>(),
        gh<_i617.SkipTrainingSetup>(),
      ),
    );
    gh.factory<_i689.ProgramBuilderCubit>(
      () => _i689.ProgramBuilderCubit(
        gh<_i328.LoadTrainingSetupSnapshot>(),
        gh<_i601.SaveCustomProgram>(),
        gh<_i362.RecommendedProgramGenerator>(),
        gh<_i5.StarterExerciseCatalog>(),
      ),
    );
    gh.factory<_i846.WelcomeCubit>(
      () => _i846.WelcomeCubit(gh<_i612.LoadWelcomeSummary>()),
    );
    gh.factory<_i296.ProgramPreviewCubit>(
      () => _i296.ProgramPreviewCubit(
        gh<_i328.LoadTrainingSetupSnapshot>(),
        gh<_i402.CompleteTrainingSetup>(),
        gh<_i617.SkipTrainingSetup>(),
        gh<_i362.RecommendedProgramGenerator>(),
      ),
    );
    gh.factory<_i930.ExperienceLevelCubit>(
      () => _i930.ExperienceLevelCubit(
        gh<_i703.SaveExperienceLevel>(),
        gh<_i617.SkipTrainingSetup>(),
      ),
    );
    return this;
  }
}

class _$CoreModule extends _i158.CoreModule {}

class _$TrainingSetupInjectionModule
    extends _i93.TrainingSetupInjectionModule {}

class _$AuthInjectionModule extends _i338.AuthInjectionModule {}

class _$OnboardingInjectionModule extends _i678.OnboardingInjectionModule {}
