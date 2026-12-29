class Notice {
  Notice({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.published,
    required this.expires,
    required this.audience,
    required this.status,
    this.priority = 'Normal',
  });

  final String id;
  String title;
  String description;
  String category;
  DateTime published;
  DateTime expires;
  String audience;
  String status;
  String priority;

  String get effectiveStatus {
    if (expires.isBefore(DateTime.now())) return 'Expired';
    if (status == 'Scheduled' && published.isAfter(DateTime.now())) {
      return 'Scheduled';
    }
    return status == 'Scheduled' ? 'Active' : status;
  }

  Map<String, Object?> toMap() => {
        'id': id,
        'title': title,
        'description': description,
        'category': category,
        'published': published.toIso8601String(),
        'expires': expires.toIso8601String(),
        'audience': audience,
        'status': status,
        'priority': priority,
      };

  factory Notice.fromMap(Map<String, Object?> map) => Notice(
        id: map['id']! as String,
        title: map['title']! as String,
        description: map['description']! as String,
        category: map['category']! as String,
        published: DateTime.parse(map['published']! as String),
        expires: DateTime.parse(map['expires']! as String),
        audience: map['audience'] as String? ?? 'All students',
        status: map['status'] as String? ?? 'Active',
        priority: map['priority'] as String? ?? 'Normal',
      );
}

class NotificationEntry {
  const NotificationEntry({
    required this.id,
    required this.noticeId,
    required this.title,
    required this.body,
    required this.category,
    required this.createdAt,
    required this.isRead,
  });

  final int id;
  final String noticeId;
  final String title;
  final String body;
  final String category;
  final DateTime createdAt;
  final bool isRead;

  factory NotificationEntry.fromMap(Map<String, Object?> map) =>
      NotificationEntry(
        id: map['id']! as int,
        noticeId: map['notice_id']! as String,
        title: map['title']! as String,
        body: map['body']! as String,
        category: map['category']! as String,
        createdAt: DateTime.parse(map['created_at']! as String),
        isRead: (map['is_read'] as int? ?? 0) == 1,
      );
}
