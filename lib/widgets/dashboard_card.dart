import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

class DashboardCard extends StatelessWidget {
  const DashboardCard(
      {super.key,
      required this.title,
      required this.value,
      required this.icon,
      required this.color,
      required this.caption});
  final String title, value, caption;
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppTheme.border)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(title,
                style: const TextStyle(
                    color: AppTheme.muted,
                    fontSize: 13,
                    fontWeight: FontWeight.w600)),
            Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                    color: color.withValues(alpha: .1),
                    borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, color: color, size: 20))
          ]),
          const SizedBox(height: 16),
          Text(value,
              style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.ink)),
          const SizedBox(height: 5),
          Text(caption,
              style: const TextStyle(fontSize: 12, color: AppTheme.muted)),
        ]),
      );
}
