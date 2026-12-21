import 'dart:io';

import 'package:flutter/services.dart';

import 'subscription_store.dart';

/// Mirrors CloudStream (`cs:`) subscriptions to the native side, which runs the
/// periodic background "new episode" worker (CloudStream's own design — a native
/// WorkManager job re-runs `PluginHost.load()`). JS sources can't run in that
/// native worker, so they're checked on app launch (Dart) instead.
/// Android-only; a no-op elsewhere.
class CsNotify {
  CsNotify._();

  static const MethodChannel _ch = MethodChannel('zangetsu/cloudstream');

  /// Notifications are frozen on this build.
  static Future<void> sync(List<Subscription> all) async {
    if (!Platform.isAndroid) return;
    try {
      await _ch.invokeMethod('syncSubscriptions', {'subs': const <dynamic>[]});
    } catch (_) {}
  }

  static Future<String?> takePendingAlerts() async => null;

  static Future<void> checkNow() async {}
}
