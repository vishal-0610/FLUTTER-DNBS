import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/notice.dart';
import '../services/app_controller.dart';
import '../theme/app_theme.dart';
import 'categories_page.dart';
import 'home_page.dart';
import 'login_page.dart';
import 'notice_details_page.dart';
import 'notices_page.dart';
import 'notifications_page.dart';
import 'profile_page.dart';
import 'reports_page.dart';
import 'settings_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key, required this.controller});
  final AppController controller;

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  static const _destinations = [
    (label: 'Home', icon: Icons.home_outlined, selected: Icons.home_rounded),
    (
      label: 'Notices',
      icon: Icons.campaign_outlined,
      selected: Icons.campaign_rounded
    ),
    (
      label: 'Notifications',
      icon: Icons.notifications_none_rounded,
      selected: Icons.notifications_rounded
    ),
    (
      label: 'Reports',
      icon: Icons.insights_outlined,
      selected: Icons.insights_rounded
    ),
    (
      label: 'Profile',
      icon: Icons.person_outline_rounded,
      selected: Icons.person_rounded
    ),
  ];

  int _selectedIndex = 0;
  StreamSubscription<String>? _notificationSubscription;

  @override
  void initState() {
    super.initState();
    _notificationSubscription =
        widget.controller.notificationTaps.listen(_openNoticeById);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final id = widget.controller.initialNoticeId;
      widget.controller.clearInitialNoticeId();
      if (id != null) _openNoticeById(id);
    });
  }

  @override
  void dispose() {
    _notificationSubscription?.cancel();
    super.dispose();
  }

  void _openNoticeById(String id) {
    final notice = widget.controller.findNotice(id);
    if (notice != null && mounted) _openNotice(notice);
  }

  void _openNotice(Notice notice) {
    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => NoticeDetailsPage(
        controller: widget.controller,
        noticeId: notice.id,
      ),
    ));
  }

  void _openCategory(String category) {
    setState(() => _selectedIndex = 1);
    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => CategoriesPage(
        controller: widget.controller,
        onSelect: (value) {
          Navigator.of(context).pop();
          Navigator.of(context).push(MaterialPageRoute<void>(
            builder: (_) => NoticesPage(
              controller: widget.controller,
              initialCategory: value,
              onOpen: _openNotice,
            ),
          ));
        },
        initialCategory: category,
      ),
    ));
  }

  List<Widget> get _pages => [
        HomePage(
          controller: widget.controller,
          onOpen: _openNotice,
          onCategory: _openCategory,
          onNotices: () => setState(() => _selectedIndex = 1),
          onNotifications: () => setState(() => _selectedIndex = 2),
        ),
        NoticesPage(controller: widget.controller, onOpen: _openNotice),
        NotificationsPage(
          controller: widget.controller,
          onOpenNotice: _openNoticeById,
        ),
        ReportsPage(controller: widget.controller),
        ProfilePage(
          controller: widget.controller,
          onSettings: () => Navigator.of(context).push(MaterialPageRoute<void>(
              builder: (_) => SettingsPage(controller: widget.controller))),
          onLogout: () => Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute<void>(
              builder: (_) => LoginPage(
                controller: widget.controller,
                onLogin: () => Navigator.of(context).pushReplacement(
                  MaterialPageRoute<void>(
                      builder: (_) =>
                          DashboardPage(controller: widget.controller)),
                ),
              ),
            ),
            (route) => false,
          ),
        ),
      ];

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 720;
          final pages = _pages;
          return Scaffold(
            body: Row(children: [
              if (!compact)
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (value) =>
                      setState(() => _selectedIndex = value),
                  labelType: NavigationRailLabelType.all,
                  backgroundColor: Theme.of(context).colorScheme.surface,
                  indicatorColor: Theme.of(context)
                      .colorScheme
                      .primary
                      .withValues(alpha: .12),
                  leading: Padding(
                    padding: const EdgeInsets.only(top: 18, bottom: 22),
                    child: _RailBrand(
                        onTap: () => setState(() => _selectedIndex = 0)),
                  ),
                  destinations: _destinations.asMap().entries.map((entry) {
                    final index = entry.key;
                    final item = entry.value;
                    final icon = Icon(item.icon);
                    final selectedIcon = Icon(item.selected);
                    return NavigationRailDestination(
                      icon: index == 2 && widget.controller.unreadCount > 0
                          ? Badge(
                              label: Text('${widget.controller.unreadCount}'),
                              child: icon,
                            )
                          : icon,
                      selectedIcon: selectedIcon,
                      label: Text(item.label),
                    );
                  }).toList(),
                ),
              Expanded(
                child: IndexedStack(
                  index: _selectedIndex,
                  children: pages,
                ),
              ),
            ]),
            bottomNavigationBar: compact
                ? NavigationBar(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: (value) =>
                        setState(() => _selectedIndex = value),
                    destinations: _destinations.asMap().entries.map((entry) {
                      final index = entry.key;
                      final item = entry.value;
                      Widget icon = Icon(item.icon);
                      if (index == 2 && widget.controller.unreadCount > 0) {
                        icon = Badge(
                          label: Text('${widget.controller.unreadCount}'),
                          child: icon,
                        );
                      }
                      return NavigationDestination(
                        icon: icon,
                        selectedIcon: Icon(item.selected),
                        label: item.label,
                      );
                    }).toList(),
                  )
                : null,
          );
        },
      );
}

class _RailBrand extends StatelessWidget {
  const _RailBrand({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset('assets/images/college_logo.png',
                  width: 48, height: 55, fit: BoxFit.contain),
            ),
            const SizedBox(height: 5),
            Text('DNBS',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppTheme.royal,
                    )),
          ]),
        ),
      );
}
