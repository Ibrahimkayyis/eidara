import 'dart:async';

import 'package:eidara/src/core/config/app_flavor.dart';
import 'package:eidara/src/core/di/app_bloc_observer.dart';
import 'package:eidara/src/core/di/injection.dart';
import 'package:eidara/src/core/firebase/firebase_initializer.dart';
import 'package:eidara/src/core/notifications/local_notification_service.dart';
import 'package:eidara/src/core/storage/hive/hive_initializer.dart';
import 'package:eidara/src/modules/auth/domain/repositories/auth_repository.dart';
import 'package:eidara/src/shared/cubits/app_settings_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Ordered app bootstrap per `Architecture.md` §6.1:
/// 1. Bindings -> 2. Firebase -> 3. Hive CE -> 4. DI -> 5. Notifications -> 6. App.
Future<void> bootstrap(
  FutureOr<Widget> Function() builder, {
  required FlavorConfig flavorConfig,
}) async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = const AppBlocObserver();

  await FirebaseInitializer.initialize(flavorConfig.flavor);
  await HiveInitializer.initialize();
  await configureDependencies(flavorConfig: flavorConfig);
  final activeUid = sl<AuthRepository>().currentUser?.uid;
  if (activeUid != null) {
    await HiveInitializer.openUserWorkoutsBox(activeUid);
  }
  await sl<LocalNotificationService>().initialize();
  sl<AppSettingsCubit>().syncLocaleOnStartup();

  runApp(await builder());
}
