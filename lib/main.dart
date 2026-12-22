import 'package:flutter/material.dart';

import 'app/app.dart';
import 'app/theme_mode_provider.dart';
import 'features/todos/data/in_memory_todo_repository.dart';
import 'features/todos/presentation/todos_controller.dart';

void main() {
  final controller = TodosController(InMemoryTodoRepository());
  runApp(
    ThemeModeProvider(
      child: TodosScope(notifier: controller, child: const TodoApp()),
    ),
  );
}
