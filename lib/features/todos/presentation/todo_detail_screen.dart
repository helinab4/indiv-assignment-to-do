import 'package:flutter/material.dart';

import '../../../app/spacing.dart';
import '../../../core/format_date.dart';
import '../domain/todo.dart';
import 'delete_todo.dart';
import 'todos_controller.dart';

/// New todo (id == null) or an existing todo (id != null).
class TodoDetailScreen extends StatefulWidget {
  const TodoDetailScreen({super.key, this.id});

  final String? id;

  @override
  State<TodoDetailScreen> createState() => _TodoDetailScreenState();
}

class _TodoDetailScreenState extends State<TodoDetailScreen> {
  // Local (ephemeral) state: only this form needs these.
  late final TextEditingController _title;
  late final TextEditingController _note;
  Todo? _existing;
  DateTime? _due;
  bool _loaded = false;

  bool get _isEditing => widget.id != null;
  bool get _canSave => _title.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController()..addListener(_onTitleChanged);
    _note = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _existing = _isEditing ? TodosScope.read(context).byId(widget.id!) : null;
    _title.text = _existing?.title ?? '';
    _note.text = _existing?.note ?? '';
    _due = _existing?.dueDate;
    _loaded = true;
  }

  void _onTitleChanged() => setState(() {}); // re-check the Save button

  @override
  void dispose() {
    _title.removeListener(_onTitleChanged);
    _title.dispose();
    _note.dispose();
    super.dispose();
  }

  void _leave() {
    final nav = Navigator.of(context);
    if (nav.canPop()) {
      nav.pop();
    } else {
      nav.pushReplacementNamed('/');
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _due ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 10),
    );
    if (!mounted || picked == null) return;
    setState(() => _due = picked);
  }

  void _save() {
    final controller = TodosScope.read(context);
    if (_existing == null) {
      controller.add(_title.text, _note.text, _due);
    } else {
      controller.update(_existing!.id, _title.text, _note.text, _due);
    }
    _leave();
  }

  void _delete() {
    deleteTodoWithUndo(context, TodosScope.read(context), _existing!);
    _leave();
  }

  @override
  Widget build(BuildContext context) {
    // Wrong id: /todo/does-not-exist
    if (_isEditing && _existing == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Todo')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.l),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Todo not found',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: AppSpacing.m),
                FilledButton(
                  style:
                      FilledButton.styleFrom(minimumSize: const Size(0, 48)),
                  onPressed: () =>
                      Navigator.of(context).pushReplacementNamed('/'),
                  child: const Text('Back to my todos'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(_isEditing ? 'Edit todo' : 'New todo')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.m),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _title,
                    autofocus: !_isEditing,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Title *',
                      helperText: 'Required',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.m),
                  TextField(
                    controller: _note,
                    minLines: 3,
                    maxLines: 5,
                    decoration:
                        const InputDecoration(labelText: 'Note (optional)'),
                  ),
                  const SizedBox(height: AppSpacing.m),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 48),
                            alignment: Alignment.centerLeft,
                          ),
                          onPressed: _pickDate,
                          icon: const Icon(Icons.calendar_today),
                          label: Text(_due == null
                              ? 'Set due date (optional)'
                              : 'Due ${formatDate(_due!)}'),
                        ),
                      ),
                      if (_due != null)
                        IconButton(
                          tooltip: 'Clear due date',
                          icon: const Icon(Icons.close),
                          onPressed: () => setState(() => _due = null),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.l),
                  FilledButton(
                    // Disabled while the title is empty.
                    onPressed: _canSave ? _save : null,
                    child: const Text('Save'),
                  ),
                  if (_isEditing) ...[
                    const SizedBox(height: AppSpacing.s),
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        foregroundColor: cs.error,
                        minimumSize: const Size(0, 48),
                      ),
                      onPressed: _delete,
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Delete'),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
