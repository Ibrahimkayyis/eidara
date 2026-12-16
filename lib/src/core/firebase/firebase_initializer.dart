import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eidara/src/core/config/app_flavor.dart';
import 'package:eidara/src/core/firebase/firebase_options_dev.dart' as dev;
import 'package:eidara/src/core/firebase/firebase_options_prod.dart' as prod;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

/// Initializes Firebase for the active [AppFlavor] (`dev` or `prod`).
abstract final class FirebaseInitializer {
  static Future<void> initialize(AppFlavor flavor) async {
    final options = switch (flavor) {
      AppFlavor.dev => dev.DefaultFirebaseOptions.currentPlatform,
      AppFlavor.prod => prod.DefaultFirebaseOptions.currentPlatform,
    };

    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(options: options);
    }

    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: true,
    );

    if (!kIsWeb) {
      await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(
        !kDebugMode || flavor.isDev,
      );
      FlutterError.onError =
          FirebaseCrashlytics.instance.recordFlutterFatalError;
      PlatformDispatcher.instance.onError = (error, stack) {
        unawaited(
          FirebaseCrashlytics.instance.recordError(error, stack, fatal: true),
        );
        return true;
      };
    }
  }
}
