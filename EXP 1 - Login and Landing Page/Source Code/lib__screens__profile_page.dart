import 'package:material_ui/material_ui.dart';
import '../services/app_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/design_components.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage(
      {super.key,
      required this.controller,
      required this.onSettings,
      required this.onLogout});
  final AppController controller;
  final VoidCallback onSettings;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final email = controller.signedInEmail ?? 'admin@hitech.edu';
    final name = email
        .split('@')
        .first
        .split(RegExp(r'[._-]'))
        .map((part) =>
            part.isEmpty ? '' : '${part[0].toUpperCase()}${part.substring(1)}')
        .join(' ');
    return ListView(padding: const EdgeInsets.only(bottom: 24), children: [
      const PageHeader(
          title: 'Profile', subtitle: 'Your campus account and preferences.'),
      Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Card(
              child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(children: [
                    Container(
                      width: 82,
                      height: 82,
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                          color: AppTheme.royal.withValues(alpha: .08),
                          borderRadius: BorderRadius.circular(25)),
                      child: ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: Image.asset('assets/images/college_logo.png',
                              fit: BoxFit.contain)),
                    ),
                    const SizedBox(height: 13),
                    Text(name,
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text(email, style: const TextStyle(color: AppTheme.muted)),
                    const SizedBox(height: 10),
                    const Chip(
                        avatar: Icon(Icons.verified_user_outlined, size: 16),
                        label: Text('Demo administrator')),
                  ])))),
      const SizedBox(height: 17),
      Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Card(
              child: Column(children: [
            ListTile(
                leading: const Icon(Icons.tune_rounded),
                title: const Text('Preferences'),
                subtitle: const Text('Theme and notification settings'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: onSettings),
            const Divider(height: 1, indent: 55),
            const ListTile(
                leading: Icon(Icons.school_outlined),
                title: Text('Hindustan Institute of Technology'),
                subtitle: Text('Digital Notice Board Management System')),
          ]))),
      Padding(
          padding: const EdgeInsets.all(20),
          child: OutlinedButton.icon(
              onPressed: onLogout,
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Sign out'))),
      const Center(
          child: Text(
              'Campus notices are stored on this device for this prototype.',
              style: TextStyle(fontSize: 12, color: AppTheme.muted))),
    ]);
  }
}
