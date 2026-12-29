import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../models/notice.dart';

class LocalNotificationService {
  static const _channelId = 'dnbs_notices';
  static const _channelName = 'Campus notices';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  final StreamController<String> _noticeTaps =
      StreamController<String>.broadcast();

  String? initialNoticeId;

  Stream<String> get noticeTaps => _noticeTaps.stream;

  Future<void> initialize() async {
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
      onDidReceiveNotificationResponse: (response) {
        final noticeId = response.payload;
        if (noticeId != null && noticeId.isNotEmpty) {
          _noticeTaps.add(noticeId);
        }
      },
    );

    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      await android?.createNotificationChannel(
        const AndroidNotificationChannel(
          _channelId,
          _channelName,
          description: 'New notices published to the campus board.',
          importance: Importance.high,
        ),
      );
      final launchDetails = await _plugin.getNotificationAppLaunchDetails();
      if (launchDetails?.didNotificationLaunchApp == true) {
        initialNoticeId = launchDetails?.notificationResponse?.payload;
      }
    }
  }

  Future<bool> requestPermission() async {
    if (kIsWeb) {
      final web = _plugin.resolvePlatformSpecificImplementation<
          WebFlutterLocalNotificationsPlugin>();
      if (web == null) return false;
      if (web.permissionStatus != WebNotificationPermission.granted) {
        await web.requestNotificationsPermission();
      }
      return web.permissionStatus == WebNotificationPermission.granted;
    }

    if (defaultTargetPlatform == TargetPlatform.android) {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      return await android?.requestNotificationsPermission() ?? false;
    }
    return false;
  }

  Future<bool> showNewNotice(Notice notice) async {
    final granted = await requestPermission();
    if (!granted) return false;

    final details = NotificationDetails(
      android: const AndroidNotificationDetails(
        _channelId,
        _channelName,
        channelDescription: 'New notices published to the campus board.',
        importance: Importance.high,
        priority: Priority.high,
        icon: 'ic_notice_notification',
      ),
      web: WebNotificationDetails(
        iconUrl: Uri(path: '/icons/Icon-192.png'),
      ),
    );
    await _plugin.show(
      id: notice.id.hashCode & 0x7fffffff,
      title: notice.title,
      body: notice.description,
      notificationDetails: details,
      payload: notice.id,
    );
    return true;
  }

  Future<void> dispose() => _noticeTaps.close();
}
