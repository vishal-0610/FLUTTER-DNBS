import 'package:material_ui/material_ui.dart';

import '../models/notice.dart';
import '../services/app_controller.dart';
import '../widgets/design_components.dart';
import 'add_notice_page.dart';

class NoticesPage extends StatefulWidget {
  const NoticesPage(
      {super.key,
      required this.controller,
      required this.onOpen,
      this.initialCategory});
  final AppController controller;
  final ValueChanged<Notice> onOpen;
  final String? initialCategory;

  @override
  State<NoticesPage> createState() => _NoticesPageState();
}

class _NoticesPageState extends State<NoticesPage> {
  final _search = TextEditingController();
  String _category = 'All categories';
  String _status = 'All statuses';
  String _sort = 'Newest';

  @override
  void initState() {
    super.initState();
    _category = widget.initialCategory ?? 'All categories';
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _edit(Notice? notice) async {
    await Navigator.of(context).push(MaterialPageRoute<void>(
        builder: (_) => AddNoticePage(
              notice: notice,
              onCancel: () => Navigator.of(context).pop(),
              onSave: (value) async {
                await widget.controller.saveNotice(value);
                if (mounted) Navigator.of(context).pop();
              },
            )));
  }

  Future<void> _delete(Notice notice) async {
    final accepted = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
              title: const Text('Delete notice?'),
              content:
                  Text('“${notice.title}” will be removed from this device.'),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: const Text('Cancel')),
                FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text('Delete'))
              ],
            ));
    if (accepted == true) await widget.controller.deleteNotice(notice.id);
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final all = [...widget.controller.notices];
        all.sort((a, b) => switch (_sort) {
              'Oldest' => a.published.compareTo(b.published),
              'Expiry' => a.expires.compareTo(b.expires),
              'Priority' => (a.priority == 'Urgent'
                      ? 0
                      : a.priority == 'Important'
                          ? 1
                          : 2)
                  .compareTo(b.priority == 'Urgent'
                      ? 0
                      : b.priority == 'Important'
                          ? 1
                          : 2),
              _ => b.published.compareTo(a.published),
            });
        final query = _search.text.trim().toLowerCase();
        final filtered = all
            .where((notice) =>
                (_category == 'All categories' ||
                    notice.category == _category) &&
                (_status == 'All statuses' ||
                    notice.effectiveStatus == _status) &&
                ('${notice.title} ${notice.description} ${notice.category}'
                    .toLowerCase()
                    .contains(query)))
            .toList();
        return Column(children: [
          PageHeader(
              title: 'Notices',
              subtitle: 'Browse campus updates and announcements.',
              trailing: FilledButton.icon(
                  onPressed: () => _edit(null),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('New'))),
          Expanded(
              child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  children: [
                SearchInput(
                    controller: _search, onChanged: (_) => setState(() {})),
                const SizedBox(height: 11),
                Wrap(spacing: 9, runSpacing: 9, children: [
                  _filter(
                      'Category',
                      _category,
                      ['All categories', ...dnbsCategories],
                      (v) => setState(() => _category = v)),
                  _filter(
                      'Status',
                      _status,
                      const ['All statuses', 'Active', 'Scheduled', 'Expired'],
                      (v) => setState(() => _status = v)),
                  _filter(
                      'Sort',
                      _sort,
                      const ['Newest', 'Oldest', 'Expiry', 'Priority'],
                      (v) => setState(() => _sort = v)),
                ]),
                const SizedBox(height: 16),
                if (widget.controller.isLoading)
                  const SizedBox(height: 260, child: LoadingState())
                else if (filtered.isEmpty)
                  SizedBox(
                      height: 300,
                      child: EmptyState(
                        icon: Icons.search_off_rounded,
                        title: 'No matching notices',
                        message: 'Try another search or filter.',
                        action: FilledButton.icon(
                            onPressed: () => _edit(null),
                            icon: const Icon(Icons.add),
                            label: const Text('Create notice')),
                      ))
                else
                  ...filtered.map((notice) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: NoticeCard(
                        notice: notice,
                        onTap: () => widget.onOpen(notice),
                        trailing: PopupMenuButton<String>(
                          tooltip: 'Notice actions',
                          onSelected: (action) {
                            if (action == 'edit') _edit(notice);
                            if (action == 'delete') _delete(notice);
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(
                                value: 'edit', child: Text('Edit notice')),
                            PopupMenuItem(
                                value: 'delete', child: Text('Delete notice'))
                          ],
                        ),
                      ))),
              ])),
        ]);
      });

  Widget _filter(String label, String value, List<String> options,
          ValueChanged<String> onChanged) =>
      PopupMenuButton<String>(
        onSelected: onChanged,
        itemBuilder: (context) => options
            .map((option) => PopupMenuItem(value: option, child: Text(option)))
            .toList(),
        child: InputChip(
            label: Text('$label: $value'),
            onPressed: null,
            avatar: const Icon(Icons.tune_rounded, size: 17)),
      );
}
