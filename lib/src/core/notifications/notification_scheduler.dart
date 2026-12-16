import 'package:eidara/src/core/config/app_constants.dart';
import 'package:eidara/src/core/notifications/local_notification_service.dart';
import 'package:injectable/injectable.dart';

/// Schedules and cancels rest-timer notifications anchored to `restEndsAtUtc`.
@lazySingleton
class NotificationScheduler {
  const NotificationScheduler(this._service);

  final LocalNotificationService _service;

  Future<bool> scheduleRestTimerEnd({
    required DateTime restEndsAtUtc,
    required String title,
    required String body,
  }) async {
    final granted = await _service.requestPermission();
    if (!granted) return false;
    await _service.scheduleAt(
      id: AppConstants.restTimerNotificationId,
      scheduledAtUtc: restEndsAtUtc,
      title: title,
      body: body,
    );
    return true;
  }

  Future<void> cancelRestTimer() {
    return _service.cancel(AppConstants.restTimerNotificationId);
  }
}
