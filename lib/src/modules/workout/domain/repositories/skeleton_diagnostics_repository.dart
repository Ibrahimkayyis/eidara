import 'package:eidara/src/core/result/result.dart';

final class LocalHiveSummary {
  const LocalHiveSummary({required this.count, this.latestId});

  final int count;
  final String? latestId;
}

/// Walking-skeleton repository contract for validating Hive CE, Firestore
/// offline cache, and Crashlytics without leaking storage SDKs into presentation.
abstract interface class SkeletonDiagnosticsRepository {
  Future<Result<LocalHiveSummary>> saveAndFlushTestWorkout(String uid);

  Future<Result<LocalHiveSummary>> readLocalTestWorkouts(String uid);

  Future<Result<String>> writeFirestoreOfflineProbe(String uid);

  Future<Result<void>> recordNonFatalTestError();

  void triggerTestCrash();
}
