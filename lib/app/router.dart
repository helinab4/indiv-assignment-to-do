import 'package:flutter/material.dart';

import '../features/todos/presentation/todo_detail_screen.dart';
import '../features/todos/presentation/todo_list_screen.dart';

/// Simple named-route routing.
///   /           -> Todo List
///   /todo/new   -> Todo Detail (new)
///   /todo/:id   -> Todo Detail (existing)
Route<dynamic> onGenerateRoute(RouteSettings settings) {
  final name = settings.name ?? '/';
  if (name == '/' || name.isEmpty) {
    return MaterialPageRoute<void>(
      settings: const RouteSettings(name: '/'),
      builder: (_) => const TodoListScreen(),
    );
  }
  if (name == '/todo/new') {
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => const TodoDetailScreen(),
    );
  }
  const prefix = '/todo/';
  if (name.startsWith(prefix)) {
    final id = name.substring(prefix.length);
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => TodoDetailScreen(id: id),
    );
  }
  // Unknown route -> list.
  return MaterialPageRoute<void>(
    settings: const RouteSettings(name: '/'),
    builder: (_) => const TodoListScreen(),
  );
}


