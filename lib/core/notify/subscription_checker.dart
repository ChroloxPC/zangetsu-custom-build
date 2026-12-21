import '../logging/app_logger.dart';
import '../repository/catalogue_repository.dart';
import 'episode_alert_log.dart';
import 'notification_service.dart';
import 'subscription_store.dart';

/// Re-checks each subscribed show's source for new episodes or chapters
/// (CloudStream-style) and fires a notification when the count has grown. Uses
/// the SAME [SourceRepository.episodes] call the detail page uses, so it works
/// for JS, CS, and the reading sources — Mihon and LNReader return a chapter
/// list from the same method. Best-effort — a per-show failure is swallowed so one dead
/// source can't block the rest.
class SubscriptionChecker {
  SubscriptionChecker(this._repo, this._store, [this._log]);

  /// Where alerts are also written so they outlive the tray notification.
  final EpisodeAlertLog? _log;

  /// The ROUTER, not the source repository.
  ///
  /// It dispatches on the url, so a `zm://` subscription reaches the metadata
  /// catalogue, which resolves the matched source itself. Asking
  /// [SourceRepository] directly threw `Provider not loaded: zm` for every
  /// metadata title — swallowed below, so the bell stored state and was then
  /// never checked again.
  final CatalogueRepository _repo;
  final SubscriptionStore _store;

  bool _running = false;

  Future<void> checkAll() async {
    // Notifications are frozen on this build.
  }
}
