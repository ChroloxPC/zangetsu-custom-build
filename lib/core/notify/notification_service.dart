import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'notification_router.dart';

/// Thin wrapper over flutter_local_notifications.
///
/// Two different jobs, with two different platform stories:
///
///   • "New episode" alerts stay ANDROID-ONLY. They depend on the app waking
///     itself to check what aired, and iOS background refresh is a suggestion
///     the system is free to ignore — an alert that fires whenever iOS feels
///     like it is worse than none.
///   • Push broadcasts ([showMessage]) work on iOS too: APNs does the waking,
///     so none of the above applies.
class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  final Dio _dio = Dio();
  // Native (CS worker) notification taps come over this channel.
  static const MethodChannel _notifChannel = MethodChannel(
    'zangetsu/notifications',
  );
  bool _inited = false;

  Future<bool> get canShowAlerts async => false;

  Future<void> init() async {
    _inited = true;
  }

  Future<void> handleLaunch() async {}

  Future<void> showNewEpisode({
    required int id,
    required String title,
    required int episode,
    String? payload,
    bool reading = false,
  }) async {}

  /// Stable id for the "source updates available" notification, so a later check
  /// REPLACES the previous one instead of stacking.
  static const int _sourceUpdatesNotifId = 90001;

  Future<void> showSourceUpdates({required int count}) async {}

  Future<void> showMessage({
    required int id,
    required String title,
    required String body,
    String? imageUrl,
    String? payload,
  }) async {}

  /// Download a remote image into a temp file for a big-picture notification.
  /// Returns null on any failure so the notification still shows as text.
  Future<FilePathAndroidBitmap?> _downloadBitmap(String url) async {
    try {
      final res = await _dio.get<List<int>>(
        url,
        options: Options(
          responseType: ResponseType.bytes,
          receiveTimeout: const Duration(seconds: 10),
          sendTimeout: const Duration(seconds: 10),
        ),
      );
      final bytes = res.data;
      if (bytes == null || bytes.isEmpty) return null;
      final file = File(
        '${Directory.systemTemp.path}/notif_${url.hashCode}.img',
      );
      await file.writeAsBytes(bytes);
      return FilePathAndroidBitmap(file.path);
    } catch (_) {
      return null;
    }
  }
}
