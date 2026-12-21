import '../repository/catalogue_repository.dart';
import 'episode_alert_log.dart';
import 'subscription_store.dart';

/// Notifications are frozen on this build.
class SubscriptionChecker {
  SubscriptionChecker(
    CatalogueRepository repo,
    SubscriptionStore store, [
    EpisodeAlertLog? log,
  ]);

  Future<void> checkAll() async {}
}
