import 'package:dio/dio.dart';

import 'announcement.dart';

/// Announcements are frozen on this build.
class AnnouncementService {
  AnnouncementService(Dio dio, AnnouncementStore store);

  Future<List<Announcement>> check() async => const [];
}
