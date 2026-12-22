import '../domain/todo.dart';

/// Keeps todos in memory. Swap for a database later by changing one provider.
class InMemoryTodoRepository implements TodoRepository {
  List<Todo> _todos = [
    Todo(
      id: 'seed-1',
      title: 'Read Chapter 3B',
      note: 'Theme, state, routing',
      dueDate: DateTime(2026, 12, 25),
    ),
    const Todo(id: 'seed-2', title: 'Finish the todo assignment'),
  ];

  @override
  List<Todo> load() => _todos;

  @override
  void save(List<Todo> todos) => _todos = List.unmodifiable(todos);
}


