import 'package:material_ui/material_ui.dart';
import '../models/notice.dart';
import '../theme/app_theme.dart';

String formatDate(DateTime date) =>
    '${date.day.toString().padLeft(2, '0')} ${_month(date.month)} ${date.year}';

String _month(int month) => const [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ][month - 1];

class NoticeTable extends StatelessWidget {
  const NoticeTable({
    super.key,
    required this.notices,
    required this.onEdit,
    required this.onDelete,
  });

  final List<Notice> notices;
  final ValueChanged<Notice> onEdit;
  final ValueChanged<Notice> onDelete;

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.border),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(const Color(0xFFF8F9FB)),
              columnSpacing: 26,
              horizontalMargin: 20,
              columns: const [
                DataColumn(label: Text('NOTICE TITLE')),
                DataColumn(label: Text('CATEGORY')),
                DataColumn(label: Text('PUBLISHED')),
                DataColumn(label: Text('EXPIRES')),
                DataColumn(label: Text('STATUS')),
                DataColumn(label: Text('ACTIONS')),
              ],
              rows: notices.map(_row).toList(),
            ),
          ),
        ),
      );

  DataRow _row(Notice notice) => DataRow(cells: [
        DataCell(SizedBox(
          width: 230,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(notice.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      color: AppTheme.ink,
                      fontWeight: FontWeight.w600,
                      fontSize: 12)),
              Text(notice.id,
                  style: const TextStyle(color: AppTheme.muted, fontSize: 10)),
            ],
          ),
        )),
        DataCell(Text(notice.category.replaceAll(' Notices', ''),
            style: const TextStyle(fontSize: 11, color: AppTheme.muted))),
        DataCell(Text(formatDate(notice.published),
            style: const TextStyle(fontSize: 11))),
        DataCell(Text(formatDate(notice.expires),
            style: const TextStyle(fontSize: 11))),
        DataCell(_StatusChip(status: notice.effectiveStatus)),
        DataCell(Row(children: [
          IconButton(
              tooltip: 'Edit notice',
              onPressed: () => onEdit(notice),
              icon: const Icon(Icons.edit_outlined,
                  size: 17, color: AppTheme.blue)),
          IconButton(
              tooltip: 'Delete notice',
              onPressed: () => onDelete(notice),
              icon: const Icon(Icons.delete_outline,
                  size: 17, color: Color(0xFFC44F56))),
        ])),
      ]);
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});
  final String status;

  @override
  Widget build(BuildContext context) {
    final color = status == 'Active'
        ? const Color(0xFF22845A)
        : status == 'Scheduled'
            ? const Color(0xFF9A6A12)
            : const Color(0xFF7B8493);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
          color: color.withValues(alpha: .1),
          borderRadius: BorderRadius.circular(20)),
      child: Text(status,
          style: TextStyle(
              color: color, fontSize: 10, fontWeight: FontWeight.w600)),
    );
  }
}
