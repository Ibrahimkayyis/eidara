/// Canonical Cloud Firestore paths under `users/{uid}` (`Architecture.md` §6.6).
abstract final class FirestorePaths {
  static String userDoc(String uid) => 'users/$uid';
  static String profile(String uid) => 'users/$uid/profile/main';
  static String settings(String uid) => 'users/$uid/settings/main';
  static String programs(String uid) => 'users/$uid/programs';
  static String workouts(String uid) => 'users/$uid/workouts';
  static String weeklyTargets(String uid) => 'users/$uid/weeklyTargets';
  static String streakProtections(String uid) => 'users/$uid/streakProtections';
  static String diagnostics(String uid) => 'users/$uid/diagnostics';
}
