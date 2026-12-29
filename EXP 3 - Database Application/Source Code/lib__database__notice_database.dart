import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import '../data/sample_notices.dart';
import '../models/notice.dart';

class NoticeDatabase {
  NoticeDatabase._(this._database);

  final Database _database;

  static Future<NoticeDatabase> open() async {
    if (kIsWeb) databaseFactory = databaseFactoryFfiWeb;
    final databasePath = kIsWeb
        ? 'dnbs_local.sqlite'
        : path.join(await getDatabasesPath(), 'dnbs_local.sqlite');
    final database = await openDatabase(
      databasePath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE notices (
            id TEXT PRIMARY KEY,
            title TEXT NOT NULL,
            description TEXT NOT NULL,
            category TEXT NOT NULL,
            published TEXT NOT NULL,
            expires TEXT NOT NULL,
            audience TEXT NOT NULL,
            status TEXT NOT NULL,
            priority TEXT NOT NULL DEFAULT 'Normal'
          )
        ''');
        await db.execute('''
          CREATE TABLE notifications (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            notice_id TEXT NOT NULL,
            title TEXT NOT NULL,
            body TEXT NOT NULL,
            category TEXT NOT NULL,
            created_at TEXT NOT NULL,
            is_read INTEGER NOT NULL DEFAULT 0
          )
        ''');
      },
    );
    final store = NoticeDatabase._(database);
    await store._seedIfEmpty();
    return store;
  }

  Future<void> _seedIfEmpty() async {
    final existing =
        await _database.query('notices', columns: ['id'], limit: 1);
    if (existing.isNotEmpty) return;
    final batch = _database.batch();
    for (final notice in sampleNotices) {
      batch.insert('notices', notice.toMap());
    }
    await batch.commit(noResult: true);
  }

  Future<List<Notice>> getNotices() async {
    final rows = await _database.query('notices', orderBy: 'published DESC');
    return rows.map(Notice.fromMap).toList();
  }

  Future<Notice?> getNotice(String id) async {
    final rows = await _database.query(
      'notices',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return rows.isEmpty ? null : Notice.fromMap(rows.first);
  }

  Future<void> saveNotice(Notice notice) async {
    await _database.insert(
      'notices',
      notice.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> deleteNotice(String id) async {
    await _database.delete('notices', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> addNotification(Notice notice) => _database.insert(
        'notifications',
        {
          'notice_id': notice.id,
          'title': notice.title,
          'body': notice.description,
          'category': notice.category,
          'created_at': DateTime.now().toIso8601String(),
          'is_read': 0,
        },
      );

  Future<List<NotificationEntry>> getNotifications() async {
    final rows =
        await _database.query('notifications', orderBy: 'created_at DESC');
    return rows.map(NotificationEntry.fromMap).toList();
  }

  Future<int> unreadNotificationCount() async {
    final rows = await _database.rawQuery(
        'SELECT COUNT(*) AS total FROM notifications WHERE is_read = 0');
    return Sqflite.firstIntValue(rows) ?? 0;
  }

  Future<void> markNotificationRead(int id) async {
    await _database.update('notifications', {'is_read': 1},
        where: 'id = ?', whereArgs: [id]);
  }

  Future<void> markAllNotificationsRead() async {
    await _database.update('notifications', {'is_read': 1},
        where: 'is_read = 0');
  }

  Future<void> clearNotifications() => _database.delete('notifications');

  Future<void> close() => _database.close();
}
