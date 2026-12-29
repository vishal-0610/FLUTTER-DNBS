import 'package:material_ui/material_ui.dart';
import '../services/app_controller.dart';
import '../theme/app_theme.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key, required this.controller});
  final AppController controller;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
      animation: controller,
      builder: (context, _) => Scaffold(
            appBar: AppBar(title: const Text('Settings')),
            body: ListView(
                padding: const EdgeInsets.fromLTRB(20, 5, 20, 26),
                children: [
                  Text('Appearance',
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Card(
                      child: Column(children: [
                    _themeTile(
                        context,
                        ThemeMode.system,
                        'System default',
                        'Follow your device appearance',
                        Icons.brightness_auto_rounded),
                    const Divider(height: 1, indent: 58),
                    _themeTile(context, ThemeMode.light, 'Light',
                        'Bright and clear', Icons.light_mode_outlined),
                    const Divider(height: 1, indent: 58),
                    _themeTile(context, ThemeMode.dark, 'Dark',
                        'Lower light interface', Icons.dark_mode_outlined),
                  ])),
                  const SizedBox(height: 20),
                  Text('Notifications',
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Card(
                      child: Column(children: [
                    SwitchListTile(
                        value: controller.notificationsEnabled,
                        onChanged: controller.setNotificationsEnabled,
                        title: const Text('Notice alerts'),
                        subtitle: const Text(
                            'Create a local alert when a notice is added'),
                        secondary:
                            const Icon(Icons.notifications_active_outlined)),
                    const Divider(height: 1, indent: 58),
                    ListTile(
                        leading: const Icon(Icons.notifications_outlined),
                        title: const Text('Check device permission'),
                        subtitle: const Text(
                            'Allow notifications in the browser or device settings'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () async {
                          final granted =
                              await controller.requestNotificationPermission();
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                content: Text(granted
                                    ? 'Notification permission is enabled.'
                                    : 'Notification permission was not granted.')));
                          }
                        }),
                  ])),
                  const SizedBox(height: 20),
                  Text('About this prototype',
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  const Card(
                      child: ListTile(
                          leading: Icon(Icons.info_outline_rounded),
                          title: Text('Digital Notice Board Management System'),
                          subtitle: Text(
                              'Hindustan Institute of Technology · Local demo build\nSign in uses a documented prototype account. Data remains on this device.'))),
                ]),
          ));

  Widget _themeTile(BuildContext context, ThemeMode value, String title,
          String subtitle, IconData icon) =>
      ListTile(
        leading: Icon(icon, color: AppTheme.royal),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: controller.themeMode == value
            ? const Icon(Icons.check_circle_rounded, color: AppTheme.royal)
            : const Icon(Icons.circle_outlined),
        onTap: () => controller.setThemeMode(value),
      );
}
