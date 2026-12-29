class NoticeReport {
  const NoticeReport({
    required this.total,
    required this.active,
    required this.scheduled,
    required this.expired,
    required this.byCategory,
  });

  final int total;
  final int active;
  final int scheduled;
  final int expired;
  final Map<String, int> byCategory;

  factory NoticeReport.fromMap(Map<String, Object?> values) => NoticeReport(
        total: values['total'] as int? ?? 0,
        active: values['active'] as int? ?? 0,
        scheduled: values['scheduled'] as int? ?? 0,
        expired: values['expired'] as int? ?? 0,
        byCategory: (values['byCategory'] as Map<Object?, Object?>? ?? {})
            .map((key, value) => MapEntry(key.toString(), value as int)),
      );
}
