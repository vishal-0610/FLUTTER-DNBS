import 'package:material_ui/material_ui.dart';

import 'screens/login_page.dart';
import 'theme/app_theme.dart';
import 'screens/dashboard_page.dart';
import 'services/app_controller.dart';

final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    final controller = await AppController.create();
    runApp(NoticeBoardApp(controller: controller));
  } catch (error) {
    runApp(_StartupErrorApp(error: error));
  }
}

class NoticeBoardApp extends StatelessWidget {
  const NoticeBoardApp({super.key, required this.controller});
  final AppController controller;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: controller,
        builder: (context, _) => MaterialApp(
          title: 'Digital Notice Board System',
          debugShowCheckedModeBanner: false,
          navigatorKey: appNavigatorKey,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: controller.themeMode,
          home: LoginPage(
            controller: controller,
            onLogin: () => appNavigatorKey.currentState!.pushReplacement(
              MaterialPageRoute<void>(
                  builder: (_) => DashboardPage(controller: controller)),
            ),
          ),
        ),
      );
}

class _StartupErrorApp extends StatelessWidget {
  const _StartupErrorApp({required this.error});
  final Object error;

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.storage_rounded,
                        size: 42, color: AppTheme.royal),
                    const SizedBox(height: 16),
                    const Text('DNBS could not start',
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 9),
                    Text('$error', textAlign: TextAlign.center),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}
