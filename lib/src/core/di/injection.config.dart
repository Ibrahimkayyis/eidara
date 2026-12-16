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
import 'package:eidara/src/modules/auth/data/datasources/firebase_auth_datasource.dart'
    as _i669;
import 'package:eidara/src/modules/auth/data/repositories/auth_repository_impl.dart'
    as _i180;
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart'
    as _i547;
import 'package:eidara/src/modules/auth/presentation/cubit/auth_cubit.dart'
    as _i271;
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
    gh.lazySingleton<_i1.IdGenerator>(() => const _i1.UuidGenerator());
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
    gh.lazySingleton<_i669.FirebaseAuthDataSource>(
      () => _i669.FirebaseAuthDataSource(gh<_i59.FirebaseAuth>()),
    );
    gh.lazySingleton<_i662.AppSettingsCubit>(
      () => _i662.AppSettingsCubit(gh<_i262.PreferencesService>()),
    );
    gh.lazySingleton<_i547.AuthRepository>(
      () => _i180.AuthRepositoryImpl(gh<_i669.FirebaseAuthDataSource>()),
    );
    gh.factory<_i186.SkeletonDiagnosticsCubit>(
      () => _i186.SkeletonDiagnosticsCubit(
        gh<_i365.SkeletonDiagnosticsRepository>(),
        gh<_i547.AuthRepository>(),
        gh<_i983.NotificationScheduler>(),
      ),
    );
    gh.factory<_i271.AuthCubit>(
      () => _i271.AuthCubit(gh<_i547.AuthRepository>()),
    );
    gh.lazySingleton<_i106.AuthGuard>(
      () => _i106.AuthGuard(gh<_i547.AuthRepository>()),
    );
    gh.lazySingleton<_i655.AppRouter>(
      () => _i655.AppRouter(gh<_i106.AuthGuard>()),
    );
    return this;
  }
}

class _$CoreModule extends _i158.CoreModule {}
