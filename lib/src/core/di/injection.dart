import 'package:eidara/src/core/config/app_flavor.dart';
import 'package:eidara/src/core/di/injection.config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

final GetIt sl = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies({required FlavorConfig flavorConfig}) async {
  if (!sl.isRegistered<FlavorConfig>()) {
    sl.registerSingleton<FlavorConfig>(flavorConfig);
  }
  await sl.init();
}
