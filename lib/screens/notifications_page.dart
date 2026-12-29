import 'package:material_ui/material_ui.dart';
import '../services/app_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/design_components.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage(
      {super.key, required this.controller, required this.onOpenNotice});
  final AppController controller;
  final ValueChanged<String> onOpenNotice;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
      animation: controller,
      builder: (context, _) => Column(children: [
            PageHeader(
                title: 'Notifications',
                subtitle: '${controller.unreadCount} unread campus updates',
                trailing: PopupMenuButton<String>(
                    onSelected: (value) async {
                      if (value == 'read') {
                        await controller.markAllNotificationsRead();
                      } else {
                        await controller.clearNotifications();
                      }
                    },
                    itemBuilder: (_) => const [
                          PopupMenuItem(
                              value: 'read', child: Text('Mark all as read')),
                          PopupMenuItem(
                              value: 'clear', child: Text('Clear history'))
                        ],
                    child: const IconButton(
                        onPressed: null,
                        icon: Icon(Icons.more_horiz_rounded)))),
            Expanded(
                child: controller.notificationEntries.isEmpty
                    ? const EmptyState(
                        icon: Icons.notifications_none_rounded,
                        title: 'You’re all caught up',
                        message: 'New campus notice alerts will appear here.')
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                        itemCount: controller.notificationEntries.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 9),
                        itemBuilder: (context, index) {
                          final item = controller.notificationEntries[index];
                          return Card(
                              child: ListTile(
                            minVerticalPadding: 11,
                            leading: CircleAvatar(
                                backgroundColor: item.isRead
                                    ? AppTheme.border
                                    : Theme.of(context)
                                        .colorScheme
                                        .primary
                                        .withValues(alpha: .12),
                                child: Icon(Icons.campaign_outlined,
                                    color: item.isRead
                                        ? AppTheme.muted
                                        : Theme.of(context)
                                            .colorScheme
                                            .primary)),
                            title: Text(item.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontWeight: item.isRead
                                        ? FontWeight.w500
                                        : FontWeight.w700)),
                            subtitle: Text(
                                '${item.category} · ${shortDate(item.createdAt)}\n${item.body}',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis),
                            isThreeLine: true,
                            onTap: () async {
                              await controller.markNotificationRead(item.id);
                              onOpenNotice(item.noticeId);
                            },
                          ));
                        })),
          ]));
}
