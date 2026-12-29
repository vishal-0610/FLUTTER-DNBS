import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../services/app_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/design_components.dart';
import 'add_notice_page.dart';

class NoticeDetailsPage extends StatelessWidget {
  const NoticeDetailsPage(
      {super.key, required this.controller, required this.noticeId});
  final AppController controller;
  final String noticeId;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final notice = controller.findNotice(noticeId);
        if (notice == null) {
          return Scaffold(
              appBar: AppBar(),
              body: const EmptyState(
                  icon: Icons.article_outlined,
                  title: 'Notice unavailable',
                  message: 'It may have been deleted.'));
        }
        return Scaffold(
            appBar: AppBar(title: const Text('Notice details'), actions: [
              IconButton(
                  tooltip: 'Copy notice',
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(
                        text: '${notice.title}\n\n${notice.description}'));
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Notice copied')));
                    }
                  },
                  icon: const Icon(Icons.copy_rounded)),
              PopupMenuButton<String>(
                  onSelected: (action) async {
                    if (action == 'edit') {
                      await Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                              builder: (_) => AddNoticePage(
                                  notice: notice,
                                  onCancel: () => Navigator.pop(context),
                                  onSave: (value) async {
                                    await controller.saveNotice(value);
                                    if (context.mounted) Navigator.pop(context);
                                  })));
                    }
                    if (action == 'delete') {
                      await controller.deleteNotice(notice.id);
                      if (context.mounted) Navigator.pop(context);
                    }
                  },
                  itemBuilder: (_) => const [
                        PopupMenuItem(value: 'edit', child: Text('Edit')),
                        PopupMenuItem(value: 'delete', child: Text('Delete'))
                      ]),
            ]),
            body: ListView(padding: const EdgeInsets.all(20), children: [
              Wrap(spacing: 8, runSpacing: 8, children: [
                Chip(label: Text(notice.category)),
                Chip(label: Text(notice.effectiveStatus)),
                if (notice.priority != 'Normal')
                  Chip(label: Text(notice.priority))
              ]),
              const SizedBox(height: 12),
              Text(notice.title,
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 17),
              Card(
                  child: Padding(
                      padding: const EdgeInsets.all(17),
                      child: Column(children: [
                        _metadata(context, Icons.calendar_today_outlined,
                            'Published', readableDate(notice.published)),
                        const Divider(height: 25),
                        _metadata(context, Icons.event_busy_outlined, 'Expires',
                            readableDate(notice.expires)),
                        const Divider(height: 25),
                        _metadata(context, Icons.groups_2_outlined, 'Audience',
                            notice.audience),
                      ]))),
              const SizedBox(height: 17),
              Card(
                  child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Announcement',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w700)),
                            const SizedBox(height: 12),
                            SelectableText(notice.description,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                        height: 1.6, color: AppTheme.muted)),
                          ]))),
            ]));
      });

  Widget _metadata(
          BuildContext context, IconData icon, String label, String value) =>
      Row(children: [
        Icon(icon, size: 19, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 12),
        Text(label, style: const TextStyle(color: AppTheme.muted)),
        const Spacer(),
        Flexible(
            child: Text(value,
                textAlign: TextAlign.end,
                style: const TextStyle(fontWeight: FontWeight.w700)))
      ]);
}
