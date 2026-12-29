import '../models/notice.dart';

final _today = DateTime.now();

final sampleNotices = <Notice>[
  Notice(
    id: 'N-1048',
    title: 'Semester registration now open',
    description:
        'Online registration for the upcoming semester is open. Complete your course selection before the deadline and contact your department office if you need help.',
    category: 'Academics',
    published: _today.subtract(const Duration(days: 2)),
    expires: _today.add(const Duration(days: 16)),
    audience: 'All students',
    status: 'Active',
    priority: 'Important',
  ),
  Notice(
    id: 'N-1047',
    title: 'End semester examination timetable',
    description:
        'The examination timetable is available through the student portal. Check your department schedule and report any timetable issue to the examination cell.',
    category: 'Examinations',
    published: _today.subtract(const Duration(days: 3)),
    expires: _today.add(const Duration(days: 10)),
    audience: 'All students',
    status: 'Active',
    priority: 'Urgent',
  ),
  Notice(
    id: 'N-1046',
    title: 'Annual cultural festival registrations',
    description:
        'Register for performances, workshops, and campus activities at the student affairs office. Team registrations close this Friday.',
    category: 'Events',
    published: _today.subtract(const Duration(days: 4)),
    expires: _today.add(const Duration(days: 8)),
    audience: 'Students and faculty',
    status: 'Active',
  ),
  Notice(
    id: 'N-1045',
    title: 'Library hours during study week',
    description:
        'The central library will extend its hours during study week. Please carry your campus ID for entry after regular hours.',
    category: 'General',
    published: _today.subtract(const Duration(days: 6)),
    expires: _today.add(const Duration(days: 22)),
    audience: 'All campus',
    status: 'Active',
  ),
  Notice(
    id: 'N-1044',
    title: 'Computer science guest lecture',
    description:
        'Join the department for a guest lecture on responsible AI systems in the auditorium. Seating is limited; arrive ten minutes early.',
    category: 'Departments',
    published: _today.add(const Duration(days: 2)),
    expires: _today.add(const Duration(days: 9)),
    audience: 'Computer science',
    status: 'Scheduled',
    priority: 'Important',
  ),
  Notice(
    id: 'N-1043',
    title: 'Campus blood donation drive',
    description:
        'Volunteer sign-up for the campus blood donation drive is now closed. Thank you to everyone who registered.',
    category: 'Events',
    published: _today.subtract(const Duration(days: 19)),
    expires: _today.subtract(const Duration(days: 12)),
    audience: 'Students and faculty',
    status: 'Active',
  ),
];
