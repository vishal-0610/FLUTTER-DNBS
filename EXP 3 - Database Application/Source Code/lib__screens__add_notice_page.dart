import 'package:material_ui/material_ui.dart';

import '../models/notice.dart';
import '../theme/app_theme.dart';
import '../widgets/design_components.dart';

const noticeCategories = dnbsCategories;

class AddNoticePage extends StatefulWidget {
  const AddNoticePage({
    super.key,
    this.notice,
    required this.onSave,
    required this.onCancel,
  });

  final Notice? notice;
  final Future<void> Function(Notice notice) onSave;
  final VoidCallback onCancel;

  @override
  State<AddNoticePage> createState() => _AddNoticePageState();
}

class _AddNoticePageState extends State<AddNoticePage> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  late String _category;
  late String _audience;
  late String _status;
  late String _priority;
  late DateTime _published;
  late DateTime _expires;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final existing = widget.notice;
    _title.text = existing?.title ?? '';
    _description.text = existing?.description ?? '';
    _category = existing?.category ?? noticeCategories.first;
    _audience = existing?.audience ?? 'All students';
    _status = existing?.status ?? 'Active';
    _priority = existing?.priority ?? 'Normal';
    _published = existing?.published ?? DateTime.now();
    _expires =
        existing?.expires ?? DateTime.now().add(const Duration(days: 14));
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool published}) async {
    final initial = published ? _published : _expires;
    final selected = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (selected == null || !mounted) return;
    setState(() {
      if (published) {
        _published = selected;
      } else {
        _expires = selected;
      }
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_expires.isAfter(_published)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Expiry date must be after the published date.'),
      ));
      return;
    }
    setState(() => _saving = true);
    try {
      await widget.onSave(Notice(
        id: widget.notice?.id ??
            'N-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
        title: _title.text.trim(),
        description: _description.text.trim(),
        category: _category,
        published: _published,
        expires: _expires,
        audience: _audience,
        status: _status,
        priority: _priority,
      ));
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Notice could not be saved: $error')));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Form(
        key: _formKey,
        child: ListView(padding: const EdgeInsets.all(20), children: [
          Text(
            widget.notice == null ? 'Share a campus update' : 'Edit notice',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 7),
          const Text('Keep the details clear and easy to act on.',
              style: TextStyle(color: AppTheme.muted)),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextFormField(
                      controller: _title,
                      textCapitalization: TextCapitalization.sentences,
                      maxLength: 100,
                      decoration: const InputDecoration(
                        labelText: 'Notice title',
                        hintText: 'Add a clear, specific title',
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                              ? 'Enter a notice title.'
                              : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _description,
                      minLines: 5,
                      maxLines: 9,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        labelText: 'Description',
                        alignLabelWithHint: true,
                        hintText: 'What should students know or do?',
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                              ? 'Enter the notice details.'
                              : null,
                    ),
                    const SizedBox(height: 16),
                    LayoutBuilder(builder: (context, constraints) {
                      final columns = constraints.maxWidth >= 580 ? 2 : 1;
                      final fields = <Widget>[
                        _dropField(
                          label: 'Category',
                          value: _category,
                          items: noticeCategories,
                          onChanged: (value) =>
                              setState(() => _category = value!),
                        ),
                        _dropField(
                          label: 'Priority',
                          value: _priority,
                          items: const ['Normal', 'Important', 'Urgent'],
                          onChanged: (value) =>
                              setState(() => _priority = value!),
                        ),
                        _dateField('Published date', _published,
                            () => _pickDate(published: true)),
                        _dateField('Expiry date', _expires,
                            () => _pickDate(published: false)),
                        _dropField(
                          label: 'Target audience',
                          value: _audience,
                          items: const [
                            'All students',
                            'Students and faculty',
                            'All campus',
                            'Faculty and staff',
                            'Computer science',
                          ],
                          onChanged: (value) =>
                              setState(() => _audience = value!),
                        ),
                        _dropField(
                          label: 'Publish status',
                          value: _status,
                          items: const ['Active', 'Scheduled'],
                          onChanged: (value) =>
                              setState(() => _status = value!),
                        ),
                      ];
                      return Wrap(
                        spacing: 12,
                        runSpacing: 13,
                        children: fields
                            .map((field) => SizedBox(
                                  width: columns == 1
                                      ? constraints.maxWidth
                                      : (constraints.maxWidth - 12) / 2,
                                  child: field,
                                ))
                            .toList(),
                      );
                    }),
                    const SizedBox(height: 20),
                    Row(children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _saving ? null : widget.onCancel,
                          child: const Text('Cancel'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _saving ? null : _submit,
                          icon: _saving
                              ? const SizedBox.square(
                                  dimension: 18,
                                  child: CircularProgressIndicator(
                                      strokeWidth: 2, color: Colors.white),
                                )
                              : const Icon(Icons.check_rounded),
                          label: Text(_saving
                              ? 'Saving…'
                              : widget.notice == null
                                  ? 'Publish notice'
                                  : 'Save changes'),
                        ),
                      ),
                    ]),
                  ]),
            ),
          ),
        ]),
      );

  Widget _dropField({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) =>
      DropdownButtonFormField<String>(
        initialValue: value,
        isExpanded: true,
        decoration: InputDecoration(labelText: label),
        items: items
            .map((item) => DropdownMenuItem(
                value: item,
                child:
                    Text(item, maxLines: 1, overflow: TextOverflow.ellipsis)))
            .toList(),
        onChanged: onChanged,
      );

  Widget _dateField(String label, DateTime date, VoidCallback onTap) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(13),
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            suffixIcon: const Icon(Icons.calendar_month_outlined),
          ),
          child: Text(readableDate(date)),
        ),
      );
}
