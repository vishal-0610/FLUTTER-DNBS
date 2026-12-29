import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../database/notice_database.dart';
import '../models/notice.dart';
import '../models/notice_report.dart';
import 'local_notification_service.dart';

class AppController extends ChangeNotifier {
  AppController._(this.database, this.notifications, this._preferences);

  final NoticeDatabase database;
  final LocalNotificationService notifications;
  final SharedPreferences _preferences;

  List<Notice> notices = [];
  List<NotificationEntry> notificationEntries = [];
  ThemeMode themeMode = ThemeMode.system;
  String? signedInEmail;
  bool notificationsEnabled = true;
  bool isLoading = true;
  Object? loadError;

  int get unreadCount =>
      notificationEntries.where((entry) => !entry.isRead).length;

  String? get initialNoticeId => notifications.initialNoticeId;

  void clearInitialNoticeId() => notifications.initialNoticeId = null;

  Stream<String> get notificationTaps => notifications.noticeTaps;

  static Future<AppController> create() async {
    final values = await SharedPreferences.getInstance();
    final database = await NoticeDatabase.open();
    final notifications = LocalNotificationService();
    await notifications.initialize();
    final controller = AppController._(database, notifications, values);
    controller.themeMode = switch (values.getString('theme_mode')) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
    controller.notificationsEnabled =
        values.getBool('notifications_enabled') ?? true;
    await controller.refresh();
    return controller;
  }

  Future<void> refresh() async {
    isLoading = true;
    loadError = null;
    notifyListeners();
    try {
      notices = await database.getNotices();
      notificationEntries = await database.getNotifications();
    } catch (error) {
      loadError = error;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void signIn(String email) {
    signedInEmail = email.trim();
    notifyListeners();
  }

  Future<bool> saveNotice(Notice notice) async {
    final isNew = notices.every((item) => item.id != notice.id);
    await database.saveNotice(notice);
    if (isNew) {
      await database.addNotification(notice);
      if (notificationsEnabled) {
        await notifications.showNewNotice(notice);
      }
    }
    await refresh();
    return isNew;
  }

  Future<void> deleteNotice(String id) async {
    await database.deleteNotice(id);
    await refresh();
  }

  Notice? findNotice(String id) {
    for (final notice in notices) {
      if (notice.id == id) return notice;
    }
    return null;
  }

  Future<void> markNotificationRead(int id) async {
    await database.markNotificationRead(id);
    await refresh();
  }

  Future<void> markAllNotificationsRead() async {
    await database.markAllNotificationsRead();
    await refresh();
  }

  Future<void> clearNotifications() async {
    await database.clearNotifications();
    await refresh();
  }

  Future<void> setThemeMode(ThemeMode value) async {
    themeMode = value;
    await _preferences.setString('theme_mode', value.name);
    notifyListeners();
  }

  Future<void> setNotificationsEnabled(bool value) async {
    notificationsEnabled = value;
    await _preferences.setBool('notifications_enabled', value);
    notifyListeners();
  }

  Future<bool> requestNotificationPermission() =>
      notifications.requestPermission();

  Future<NoticeReport> generateReport() async {
    final rows = notices
        .map((notice) => <String, String>{
              'category': notice.category,
              'status': notice.effectiveStatus,
            })
        .toList();
    final result = await compute(_calculateReport, rows);
    return NoticeReport.fromMap(result);
  }

  static Map<String, Object?> _calculateReport(List<Map<String, String>> rows) {
    var active = 0;
    var scheduled = 0;
    var expired = 0;
    final categories = <String, int>{};
    for (final row in rows) {
      final category = row['category'] ?? 'General';
      final status = row['status'];
      categories.update(category, (count) => count + 1, ifAbsent: () => 1);
      if (status == 'Active') active++;
      if (status == 'Scheduled') scheduled++;
      if (status == 'Expired') expired++;
    }
    return {
      'total': rows.length,
      'active': active,
      'scheduled': scheduled,
      'expired': expired,
      'byCategory': categories,
    };
  }

  @override
  void dispose() {
    notifications.dispose();
    database.close();
    super.dispose();
  }
}
