/// Pure Dart: no Flutter imports in the domain layer.
class Todo {
  const Todo({
    required this.id,
    required this.title,
    this.note = '',
    this.dueDate,
    this.done = false,
  });

  final String id;
  final String title;
  final String note;
  final DateTime? dueDate;
  final bool done;

  Todo copyWith({
    String? title,
    String? note,
    DateTime? dueDate,
    bool clearDueDate = false,
    bool? done,
  }) =>
      Todo(
        id: id,
        title: title ?? this.title,
        note: note ?? this.note,
        dueDate: clearDueDate ? null : (dueDate ?? this.dueDate),
        done: done ?? this.done,
      );
}

/// The boundary between the app and wherever todos are stored.
abstract interface class TodoRepository {
  List<Todo> load();
  void save(List<Todo> todos);
}


