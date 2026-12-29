import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key, required this.onLogout, this.onMenu});
  final VoidCallback onLogout;
  final VoidCallback? onMenu;
  @override
  Widget build(BuildContext context) => Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 26),
      decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(bottom: BorderSide(color: AppTheme.border))),
      child: Row(children: [
        if (onMenu != null)
          IconButton(onPressed: onMenu, icon: const Icon(Icons.menu)),
        const Spacer(),
        IconButton(
            tooltip: 'Notifications',
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('You’re all caught up.'))),
            icon: const Icon(Icons.notifications_none_rounded,
                color: AppTheme.muted)),
        const SizedBox(width: 10),
        const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFFE8EEF7),
            child: Text('AD',
                style: TextStyle(
                    color: AppTheme.blue,
                    fontSize: 12,
                    fontWeight: FontWeight.bold))),
        const SizedBox(width: 10),
        const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Admin User',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.ink)),
              Text('Administrator',
                  style: TextStyle(fontSize: 10, color: AppTheme.muted))
            ]),
        const SizedBox(width: 12),
        IconButton(
            tooltip: 'Log out',
            onPressed: onLogout,
            icon: const Icon(Icons.logout_rounded, color: AppTheme.muted))
      ]));
}
