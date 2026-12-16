/// Isolated Hive CE box names scoped per authenticated Firebase UID.
abstract final class HiveBoxNames {
  static const String workoutsSuffix = 'workouts';
  static const String activeWorkoutsSuffix = 'active_workouts';
  static const String programsSuffix = 'programs';
  static const String syncOutboxSuffix = 'sync_outbox';

  /// Generates a sanitized, UID-isolated box name so switching accounts never
  /// exposes another user's local records.
  static String forUser({required String uid, required String boxSuffix}) {
    final sanitizedUid = uid.replaceAll(RegExp('[^a-zA-Z0-9_-]'), '_');
    return 'u_${sanitizedUid}_$boxSuffix';
  }
}
