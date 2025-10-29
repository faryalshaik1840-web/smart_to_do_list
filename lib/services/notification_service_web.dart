import '../models/task.dart';

/// Web-safe no-op implementation of NotificationService.
/// The real plugin has no web implementation in this project, so keep calls safe.
class NotificationService {
  Future<void> init() async {
    // No-op on web.
    return;
  }

  Future<void> scheduleNotification(Task task) async {
    // Not supported on web in this app.
    return;
  }

  Future<void> cancelNotification(String id) async {
    // Not supported on web in this app.
    return;
  }
}
