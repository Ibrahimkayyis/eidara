import 'dart:async';

import 'package:eidara/app.dart';
import 'package:eidara/bootstrap.dart';
import 'package:eidara/src/core/config/app_flavor.dart';

void main() {
  final flavor = AppFlavor.fromEnvironment();
  unawaited(
    bootstrap(
      () => const App(),
      flavorConfig: flavor.isProd ? FlavorConfig.prod : FlavorConfig.dev,
    ),
  );
}
