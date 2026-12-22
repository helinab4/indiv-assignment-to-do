import 'package:flutter/material.dart';

import '../domain/todo.dart';
import 'todos_controller.dart';

/// Remove the todo, then offer Undo in a SnackBar.
/// Used by the list's delete icon and the detail screen's Delete button.
void deleteTodoWithUndo(BuildContext context, TodosController controller, Todo todo) {
  final messenger = ScaffoldMessenger.of(context);
  final removed = controller.remove(todo.id);
  if (removed == null) return;

  messenger
    ..clearSnackBars()
    ..showSnackBar(
      SnackBar(
        content: Text('Deleted "${todo.title}"'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => controller.restore(removed.todo, removed.index),
        ),
      ),
    );
}


