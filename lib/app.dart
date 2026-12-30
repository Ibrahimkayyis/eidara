import 'package:auto_route/auto_route.dart';
import 'package:eidara/src/core/config/app_constants.dart';
import 'package:eidara/src/core/config/app_flavor.dart';
import 'package:eidara/src/core/di/injection.dart';
import 'package:eidara/src/core/l10n/strings.g.dart';
import 'package:eidara/src/core/notifications/notification_scheduler.dart';
import 'package:eidara/src/core/router/app_router.dart';
import 'package:eidara/src/core/theme/app_theme.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/modules/onboarding/domain/repositories/onboarding_profile_repository.dart';
import 'package:eidara/src/modules/training_setup/domain/repositories/training_setup_repository.dart';
import 'package:eidara/src/modules/workout/domain/repositories/skeleton_diagnostics_repository.dart';
import 'package:eidara/src/shared/cubits/app_settings_cubit.dart';
import 'package:eidara/src/shared/cubits/app_settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class App extends StatefulWidget {
  const App({
    super.key,
    this.router,
    this.settingsCubit,
    this.authRepository,
    this.onboardingProfileRepository,
    this.trainingSetupRepository,
    this.diagnosticsRepository,
    this.notificationScheduler,
    this.flavorConfig,
  });

  final AppRouter? router;
  final AppSettingsCubit? settingsCubit;
  final AuthRepository? authRepository;
  final OnboardingProfileRepository? onboardingProfileRepository;
  final TrainingSetupRepository? trainingSetupRepository;
  final SkeletonDiagnosticsRepository? diagnosticsRepository;
  final NotificationScheduler? notificationScheduler;
  final FlavorConfig? flavorConfig;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final AppRouter _router;
  late final RouterConfig<UrlState> _routerConfig;
  late final AppSettingsCubit _settingsCubit;
  late final AuthRepository _authRepository;
  late final OnboardingProfileRepository _onboardingProfileRepository;
  late final TrainingSetupRepository _trainingSetupRepository;
  late final SkeletonDiagnosticsRepository _diagnosticsRepository;
  late final NotificationScheduler _notificationScheduler;
  late final FlavorConfig _flavorConfig;

  @override
  void initState() {
    super.initState();
    _router = widget.router ?? sl<AppRouter>();
    _routerConfig = _router.config();
    _settingsCubit = widget.settingsCubit ?? sl<AppSettingsCubit>();
    _authRepository = widget.authRepository ?? sl<AuthRepository>();
    _onboardingProfileRepository =
        widget.onboardingProfileRepository ?? sl<OnboardingProfileRepository>();
    _trainingSetupRepository =
        widget.trainingSetupRepository ?? sl<TrainingSetupRepository>();
    _diagnosticsRepository =
        widget.diagnosticsRepository ?? sl<SkeletonDiagnosticsRepository>();
    _notificationScheduler =
        widget.notificationScheduler ?? sl<NotificationScheduler>();
    _flavorConfig = widget.flavorConfig ?? sl<FlavorConfig>();
  }

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AuthRepository>.value(value: _authRepository),
        RepositoryProvider<OnboardingProfileRepository>.value(
          value: _onboardingProfileRepository,
        ),
        RepositoryProvider<TrainingSetupRepository>.value(
          value: _trainingSetupRepository,
        ),
        RepositoryProvider<SkeletonDiagnosticsRepository>.value(
          value: _diagnosticsRepository,
        ),
        RepositoryProvider<NotificationScheduler>.value(
          value: _notificationScheduler,
        ),
        RepositoryProvider<FlavorConfig>.value(value: _flavorConfig),
      ],
      child: BlocProvider<AppSettingsCubit>.value(
        value: _settingsCubit,
        child: TranslationProvider(
          child: ScreenUtilInit(
            designSize: const Size(
              AppConstants.designWidth,
              AppConstants.designHeight,
            ),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (context, _) {
              return BlocBuilder<AppSettingsCubit, AppSettingsState>(
                builder: (context, settings) {
                  return MaterialApp.router(
                    title: _flavorConfig.appName,
                    debugShowCheckedModeBanner: false,
                    theme: AppTheme.light(),
                    darkTheme: AppTheme.dark(),
                    themeMode: settings.themeMode,
                    locale: TranslationProvider.of(context).flutterLocale,
                    supportedLocales: AppLocaleUtils.supportedLocales,
                    localizationsDelegates:
                        GlobalMaterialLocalizations.delegates,
                    routerConfig: _routerConfig,
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
