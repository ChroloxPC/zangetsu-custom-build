/// Notifications are frozen on this build.
class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  Future<bool> get canShowAlerts async => false;

  Future<void> init() async {}

  Future<void> handleLaunch() async {}

  Future<void> showNewEpisode({
    required int id,
    required String title,
    required int episode,
    String? payload,
    bool reading = false,
  }) async {}

  Future<void> showSourceUpdates({required int count}) async {}

  Future<void> showMessage({
    required int id,
    required String title,
    required String body,
    String? imageUrl,
    String? payload,
  }) async {}
}
