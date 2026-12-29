import 'package:material_ui/material_ui.dart';

import '../models/notice.dart';
import '../services/app_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/design_components.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.controller,
    required this.onOpen,
    required this.onCategory,
    required this.onNotices,
    required this.onNotifications,
  });

  final AppController controller;
  final ValueChanged<Notice> onOpen;
  final ValueChanged<String> onCategory;
  final VoidCallback onNotices;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          final notices = [...controller.notices]
            ..sort((a, b) => b.published.compareTo(a.published));
          final active =
              notices.where((n) => n.effectiveStatus == 'Active').length;
          final scheduled =
              notices.where((n) => n.effectiveStatus == 'Scheduled').length;
          final urgent =
              notices.where((n) => n.priority == 'Urgent').firstOrNull;
          final email = controller.signedInEmail ?? 'student@hitech.edu';
          final displayName = email.split('@').first.replaceAll('.', ' ');

          if (controller.isLoading) return const LoadingState();
          if (controller.loadError != null) {
            return EmptyState(
              icon: Icons.cloud_off_outlined,
              title: 'Campus updates did not load',
              message: '${controller.loadError}',
              action: FilledButton.icon(
                onPressed: controller.refresh,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Try again'),
              ),
            );
          }

          return LayoutBuilder(builder: (context, constraints) {
            final wide = constraints.maxWidth >= 850;
            return CustomScrollView(slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 22, 20, 14),
                  child: Row(children: [
                    Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Good day, ${_titleCase(displayName)}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall
                                    ?.copyWith(fontWeight: FontWeight.w800)),
                            const SizedBox(height: 5),
                            const Text('Your campus, in the loop.',
                                style: TextStyle(color: AppTheme.muted)),
                          ]),
                    ),
                    IconButton.filledTonal(
                      tooltip: 'Notifications',
                      onPressed: onNotifications,
                      icon: Badge(
                        isLabelVisible: controller.unreadCount > 0,
                        label: Text('${controller.unreadCount}'),
                        child: const Icon(Icons.notifications_none_rounded),
                      ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: () => onCategory('Academics'),
                      borderRadius: BorderRadius.circular(15),
                      child: Container(
                        width: 46,
                        height: 46,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surface,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: AppTheme.border),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(11),
                          child: Image.asset('assets/images/college_logo.png',
                              fit: BoxFit.contain),
                        ),
                      ),
                    ),
                  ]),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverToBoxAdapter(
                  child: _WelcomePanel(
                    total: notices.length,
                    active: active,
                    scheduled: scheduled,
                    priorityNotice: urgent,
                    onOpenPriority:
                        urgent == null ? null : () => onOpen(urgent),
                    onNotices: onNotices,
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
                sliver: SliverToBoxAdapter(
                  child: SectionHeader(
                    title: 'Explore categories',
                    actionLabel: 'All notices',
                    onAction: onNotices,
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 7, 20, 0),
                sliver: SliverToBoxAdapter(
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: dnbsCategories.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: wide ? 5 : 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      mainAxisExtent: 132,
                    ),
                    itemBuilder: (context, index) {
                      final category = dnbsCategories[index];
                      final count = notices
                          .where((notice) => notice.category == category)
                          .length;
                      return CategoryCard(
                        category: category,
                        count: count,
                        compact: true,
                        onTap: () => onCategory(category),
                      );
                    },
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
                sliver: SliverToBoxAdapter(
                  child: SectionHeader(
                    title: 'Latest notices',
                    actionLabel: 'See all',
                    onAction: onNotices,
                  ),
                ),
              ),
              if (notices.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyState(
                    icon: Icons.campaign_outlined,
                    title: 'No notices yet',
                    message: 'New campus updates will appear here.',
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  sliver: SliverList.separated(
                    itemCount: notices.take(4).length,
                    itemBuilder: (context, index) => NoticeCard(
                        notice: notices[index],
                        onTap: () => onOpen(notices[index])),
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                  ),
                ),
            ]);
          });
        },
      );
}

class _WelcomePanel extends StatelessWidget {
  const _WelcomePanel({
    required this.total,
    required this.active,
    required this.scheduled,
    required this.priorityNotice,
    required this.onOpenPriority,
    required this.onNotices,
  });

  final int total;
  final int active;
  final int scheduled;
  final Notice? priorityNotice;
  final VoidCallback? onOpenPriority;
  final VoidCallback onNotices;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF102C57), Color(0xFF245FC2)],
          ),
          borderRadius: BorderRadius.circular(23),
          boxShadow: [
            BoxShadow(
              color: AppTheme.royal.withValues(alpha: .18),
              blurRadius: 24,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Icon(Icons.auto_awesome_rounded,
                color: AppTheme.gold, size: 18),
            const SizedBox(width: 8),
            const Expanded(
              child: Text('CAMPUS SNAPSHOT',
                  style: TextStyle(
                      color: Color(0xFFD7E4F8),
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w700,
                      fontSize: 10)),
            ),
            IconButton(
              tooltip: 'View all notices',
              onPressed: onNotices,
              icon:
                  const Icon(Icons.arrow_forward_rounded, color: Colors.white),
            ),
          ]),
          const SizedBox(height: 9),
          Text('$total updates for your campus',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  )),
          const SizedBox(height: 14),
          Wrap(spacing: 9, runSpacing: 9, children: [
            _SnapshotMetric(label: 'Active', value: active),
            _SnapshotMetric(label: 'Scheduled', value: scheduled),
          ]),
          if (priorityNotice != null) ...[
            const SizedBox(height: 16),
            InkWell(
              onTap: onOpenPriority,
              borderRadius: BorderRadius.circular(15),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: .11),
                  borderRadius: BorderRadius.circular(15),
                  border:
                      Border.all(color: Colors.white.withValues(alpha: .16)),
                ),
                child: Row(children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                        color: AppTheme.gold.withValues(alpha: .18),
                        borderRadius: BorderRadius.circular(11)),
                    child: const Icon(Icons.priority_high_rounded,
                        color: AppTheme.gold),
                  ),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Priority notice',
                              style: TextStyle(
                                  color: Color(0xFFD7E4F8), fontSize: 10)),
                          const SizedBox(height: 3),
                          Text(priorityNotice!.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700)),
                        ]),
                  ),
                  const Icon(Icons.chevron_right_rounded,
                      color: Colors.white70),
                ]),
              ),
            ),
          ],
        ]),
      );
}

class _SnapshotMetric extends StatelessWidget {
  const _SnapshotMetric({required this.label, required this.value});
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .11),
          borderRadius: BorderRadius.circular(11),
        ),
        child: Text('$value  $label',
            style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w600)),
      );
}

String _titleCase(String value) => value
    .split(RegExp(r'[._-]'))
    .where((word) => word.isNotEmpty)
    .map((word) => '${word[0].toUpperCase()}${word.substring(1)}')
    .join(' ');
