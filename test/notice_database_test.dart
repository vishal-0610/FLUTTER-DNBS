import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite/sqflite.dart' as sqflite;

import 'package:digital_notice_board/database/notice_database.dart';
import 'package:digital_notice_board/models/notice.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  sqflite.databaseFactory = databaseFactoryFfi;

  late NoticeDatabase database;
  setUp(() async => database = await NoticeDatabase.open());
  tearDown(() async => database.close());

  test('seeds sample notices and persists add, edit, and delete', () async {
    final seeded = await database.getNotices();
    expect(seeded, isNotEmpty);

    final notice = Notice(
      id: 'test-notice',
      title: 'Test notice',
      description: 'Test description',
      category: 'General',
      published: DateTime(2026, 12, 29),
      expires: DateTime(2027, 1, 5),
      audience: 'All students',
      status: 'Active',
    );
    await database.saveNotice(notice);
    expect((await database.getNotice(notice.id))?.title, 'Test notice');

    notice.title = 'Updated notice';
    await database.saveNotice(notice);
    expect((await database.getNotice(notice.id))?.title, 'Updated notice');

    await database.deleteNotice(notice.id);
    expect(await database.getNotice(notice.id), isNull);
  });
}
