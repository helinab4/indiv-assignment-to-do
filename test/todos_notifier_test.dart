import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/todos/data/in_memory_todo_repository.dart';
import 'package:todo_app/features/todos/presentation/todos_controller.dart';

void main() {
  late TodosController controller;

  setUp(() {
    controller = TodosController(InMemoryTodoRepository());
  });

  test('add puts the new todo first, trimmed, with its due date', () {
    final due = DateTime(2027, 1, 5);
    controller.add('  Buy teff  ', '', due);
    final first = controller.todos.first;
    expect(first.title, 'Buy teff');
    expect(first.dueDate, due);
  });

  test('toggle flips done', () {
    final id = controller.todos.first.id;
    controller.toggle(id);
    expect(controller.todos.first.done, isTrue);
  });

  test('update changes fields and can clear the due date', () {
    final id = controller.todos.first.id; // seed-1 has a due date
    controller.update(id, 'New title', 'n', null);
    final t = controller.todos.first;
    expect(t.title, 'New title');
    expect(t.dueDate, isNull);
  });

  test('remove then restore puts the todo back in the same place', () {
    final before = controller.todos;
    final removed = controller.remove(before[1].id)!;
    expect(controller.todos.length, before.length - 1);
    controller.restore(removed.todo, removed.index);
    expect(controller.todos[1].id, before[1].id);
  });

  test('unknown id gives null (Todo not found)', () {
    expect(controller.byId('nope'), isNull);
  });
}
