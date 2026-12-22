import 'package:flutter/material.dart';

import '../domain/todo.dart';

/// App state: the shared todo list. Uses ChangeNotifier (built-in state mgmt).
class TodosController extends ChangeNotifier {
  TodosController(this._repo) : _todos = _repo.load();

  final TodoRepository _repo;
  List<Todo> _todos;

  List<Todo> get todos => List.unmodifiable(_todos);

  void _set(List<Todo> next) {
    _todos = next;
    _repo.save(_todos);
    notifyListeners();
  }

  Todo? byId(String id) {
    for (final t in _todos) {
      if (t.id == id) return t;
    }
    return null;
  }

  void add(String title, String note, DateTime? dueDate) {
    final todo = Todo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title.trim(),
      note: note.trim(),
      dueDate: dueDate,
    );
    _set([todo, ..._todos]);
  }

  void toggle(String id) => _set([
        for (final t in _todos)
          if (t.id == id) t.copyWith(done: !t.done) else t,
      ]);

  void update(String id, String title, String note, DateTime? dueDate) => _set([
        for (final t in _todos)
          if (t.id == id)
            t.copyWith(
              title: title.trim(),
              note: note.trim(),
              dueDate: dueDate,
              clearDueDate: dueDate == null,
            )
          else
            t,
      ]);

  /// Returns what was removed and where, so the UI can offer Undo.
  ({Todo todo, int index})? remove(String id) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index == -1) return null;
    final removed = _todos[index];
    final next = [..._todos]..removeAt(index);
    _set(next);
    return (todo: removed, index: index);
  }

  void restore(Todo todo, int index) {
    final next = [..._todos];
    next.insert(index.clamp(0, next.length), todo);
    _set(next);
  }
}

/// InheritedNotifier so any screen can read/watch the todos.
class TodosScope extends InheritedNotifier<TodosController> {
  const TodosScope({
    super.key,
    required TodosController super.notifier,
    required super.child,
  });

  static TodosController of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<TodosScope>()!.notifier!;

  static TodosController read(BuildContext context) =>
      context.findAncestorWidgetOfExactType<TodosScope>()!.notifier!;
}

