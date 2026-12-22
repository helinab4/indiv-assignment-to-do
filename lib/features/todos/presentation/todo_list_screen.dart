import 'package:flutter/material.dart';

import '../../../app/motion.dart';
import '../../../app/spacing.dart';
import '../../../app/theme_mode_provider.dart';
import '../../../core/format_date.dart';
import '../domain/todo.dart';
import 'delete_todo.dart';
import 'todos_controller.dart';

class TodoListScreen extends StatelessWidget {
  const TodoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TodosScope.of(context);
    final todos = controller.todos;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My todos'),
        actions: [
          IconButton(
            tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => ThemeModeScope.controllerOf(context)
                .set(isDark ? ThemeMode.light : ThemeMode.dark),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            // Keeps lines short on tablets and the web.
            constraints: const BoxConstraints(maxWidth: 720),
            child: AnimatedSwitcher(
              duration: motionDuration(context),
              child: todos.isEmpty
                  ? const _EmptyState(key: ValueKey('empty'))
                  : _TodoList(key: const ValueKey('list'), todos: todos),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add todo',
        onPressed: () => Navigator.of(context).pushNamed('/todo/new'),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _TodoList extends StatelessWidget {
  const _TodoList({super.key, required this.todos});

  final List<Todo> todos;

  @override
  Widget build(BuildContext context) {
    final done = todos.where((t) => t.done).length;
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.m,
        AppSpacing.s,
        AppSpacing.m,
        96, // room for the floating button
      ),
      itemCount: todos.length + 1,
      itemBuilder: (context, i) {
        if (i == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.m),
            child: Text(
              '$done of ${todos.length} done',
              style: tt.labelLarge?.copyWith(color: cs.onSurfaceVariant),
            ),
          );
        }
        return _TodoTile(todo: todos[i - 1]);
      },
    );
  }
}

class _TodoTile extends StatelessWidget {
  const _TodoTile({required this.todo});

  final Todo todo;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final due = todo.dueDate;

    final today = DateTime.now();
    final overdue = due != null &&
        !todo.done &&
        due.isBefore(DateTime(today.year, today.month, today.day));

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s),
      child: AnimatedOpacity(
        duration: motionDuration(context, 200),
        opacity: todo.done ? 0.6 : 1,
        child: Card(
          margin: EdgeInsets.zero,
          child: ListTile(
            leading: Checkbox(
              value: todo.done,
              onChanged: (_) => TodosScope.read(context).toggle(todo.id),
            ),
            title: AnimatedDefaultTextStyle(
              duration: motionDuration(context, 200),
              style: tt.titleMedium!.copyWith(
                color: todo.done ? cs.onSurfaceVariant : cs.onSurface,
                decoration: todo.done ? TextDecoration.lineThrough : null,
              ),
              child: Text(todo.title),
            ),
            subtitle: due == null
                ? null
                : Text(
                    'Due ${formatDate(due)}',
                    style: tt.bodySmall?.copyWith(
                      color: overdue ? cs.error : cs.onSurfaceVariant,
                    ),
                  ),
            trailing: IconButton(
              tooltip: 'Delete',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => deleteTodoWithUndo(context, TodosScope.read(context), todo),
            ),
            onTap: () => Navigator.of(context).pushNamed('/todo/${todo.id}'),
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.l),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle_outline, size: 64, color: cs.primary),
            const SizedBox(height: AppSpacing.m),
            Text('Nothing to do yet', style: tt.titleLarge),
            const SizedBox(height: AppSpacing.s),
            Text(
              'Your list is empty.',
              style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
            ),
            const SizedBox(height: AppSpacing.l),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
              onPressed: () => Navigator.of(context).pushNamed('/todo/new'),
              child: const Text('Add your first todo'),
            ),
          ],
        ),
      ),
    );
  }
}


