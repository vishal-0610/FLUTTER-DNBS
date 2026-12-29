import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

class Sidebar extends StatelessWidget {
  const Sidebar(
      {super.key,
      required this.selected,
      required this.onSelect,
      required this.onLogout});
  final String selected;
  final ValueChanged<String> onSelect;
  final VoidCallback onLogout;
  static const entries = <(String, IconData)>[
    ('Dashboard', Icons.grid_view_rounded),
    ('All Notices', Icons.description_outlined),
    ('Add New Notice', Icons.add_box_outlined),
    ('Academic Notices', Icons.school_outlined),
    ('Examination Notices', Icons.fact_check_outlined),
    ('Events', Icons.event_outlined),
    ('Holiday Notices', Icons.beach_access_outlined),
    ('Settings', Icons.settings_outlined),
  ];
  @override
  Widget build(BuildContext context) => Container(
        width: 252,
        color: AppTheme.navy,
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Padding(
              padding: const EdgeInsets.fromLTRB(22, 24, 16, 28),
              child: Row(children: [
                Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .12),
                        borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.campaign_rounded,
                        color: Colors.white)),
                const SizedBox(width: 12),
                const Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Text('CAMPUS',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.3)),
                      Text('NOTICEBOARD',
                          style: TextStyle(
                              color: Color(0xFFB8C9DF),
                              fontSize: 9,
                              letterSpacing: 1.8))
                    ]))
              ])),
          const Padding(
              padding: EdgeInsets.fromLTRB(22, 0, 12, 9),
              child: Text('WORKSPACE',
                  style: TextStyle(
                      color: Color(0xFF92A5BD),
                      fontSize: 10,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w700))),
          ...entries.map((e) {
            final active = selected == e.$1;
            return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                child: InkWell(
                    borderRadius: BorderRadius.circular(9),
                    onTap: () => onSelect(e.$1),
                    child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 11),
                        decoration: BoxDecoration(
                            color: active
                                ? const Color(0xFF28476D)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(9)),
                        child: Row(children: [
                          Icon(e.$2,
                              color: active
                                  ? Colors.white
                                  : const Color(0xFFB8C9DF),
                              size: 19),
                          const SizedBox(width: 12),
                          Expanded(
                              child: Text(e.$1,
                                  style: TextStyle(
                                      color: active
                                          ? Colors.white
                                          : const Color(0xFFD1DAE6),
                                      fontSize: 13,
                                      fontWeight: active
                                          ? FontWeight.w600
                                          : FontWeight.w400)))
                        ]))));
          }),
          const Spacer(),
          Padding(
              padding: const EdgeInsets.all(12),
              child: InkWell(
                  onTap: onLogout,
                  child: const Padding(
                      padding: EdgeInsets.all(12),
                      child: Row(children: [
                        Icon(Icons.logout, color: Color(0xFFB8C9DF), size: 19),
                        SizedBox(width: 12),
                        Text('Log out',
                            style: TextStyle(
                                color: Color(0xFFD1DAE6), fontSize: 13))
                      ])))),
          const Padding(
              padding: EdgeInsets.fromLTRB(22, 0, 16, 18),
              child: Text('Prototype • Local demo data',
                  style: TextStyle(color: Color(0xFF92A5BD), fontSize: 10))),
        ]),
      );
}
