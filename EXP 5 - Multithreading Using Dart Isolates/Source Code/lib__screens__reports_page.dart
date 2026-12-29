import 'package:material_ui/material_ui.dart';
import '../models/notice_report.dart';
import '../services/app_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/design_components.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({super.key, required this.controller});
  final AppController controller;
  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  late Future<NoticeReport> _report;
  @override
  void initState() {
    super.initState();
    _report = widget.controller.generateReport();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) => Column(children: [
            PageHeader(
                title: 'Reports',
                subtitle: 'A snapshot of campus notice activity.',
                trailing: IconButton(
                    tooltip: 'Refresh report',
                    onPressed: () => setState(
                        () => _report = widget.controller.generateReport()),
                    icon: const Icon(Icons.refresh_rounded))),
            Expanded(
                child: FutureBuilder<NoticeReport>(
                    future: _report,
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        return EmptyState(
                            icon: Icons.error_outline,
                            title: 'Report unavailable',
                            message: '${snapshot.error}');
                      }
                      if (!snapshot.hasData) {
                        return const LoadingState(message: 'Preparing report…');
                      }
                      final report = snapshot.data!;
                      final counts = report.byCategory.entries.toList()
                        ..sort((a, b) => b.value.compareTo(a.value));
                      return ListView(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                          children: [
                            GridView.count(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                crossAxisCount:
                                    MediaQuery.sizeOf(context).width < 500
                                        ? 2
                                        : 4,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                                childAspectRatio: 1.65,
                                children: [
                                  StatCard(
                                      label: 'Total',
                                      value: '${report.total}',
                                      icon: Icons.article_outlined,
                                      color: AppTheme.royal),
                                  StatCard(
                                      label: 'Active',
                                      value: '${report.active}',
                                      icon: Icons.check_circle_outline,
                                      color: AppTheme.success),
                                  StatCard(
                                      label: 'Scheduled',
                                      value: '${report.scheduled}',
                                      icon: Icons.schedule,
                                      color: AppTheme.warning),
                                  StatCard(
                                      label: 'Expired',
                                      value: '${report.expired}',
                                      icon: Icons.event_busy_outlined,
                                      color: AppTheme.muted)
                                ]),
                            const SizedBox(height: 18),
                            Card(
                                child: Padding(
                                    padding: const EdgeInsets.all(18),
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text('Notices by category',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w700)),
                                          const SizedBox(height: 15),
                                          if (counts.isEmpty)
                                            const Text('No notice data yet.')
                                          else
                                            ...counts.map((entry) {
                                              final ratio = report.total == 0
                                                  ? 0.0
                                                  : entry.value / report.total;
                                              return Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          bottom: 15),
                                                  child: Column(children: [
                                                    Row(children: [
                                                      Expanded(
                                                          child:
                                                              Text(entry.key)),
                                                      Text('${entry.value}',
                                                          style: const TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700))
                                                    ]),
                                                    const SizedBox(height: 7),
                                                    LinearProgressIndicator(
                                                        value: ratio,
                                                        minHeight: 7,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8))
                                                  ]));
                                            }),
                                        ]))),
                          ]);
                    })),
          ]));
}
