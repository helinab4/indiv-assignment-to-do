import 'package:flutter/material.dart';

import 'router.dart';
import 'theme.dart';
import 'theme_mode_provider.dart';

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = ThemeModeScope.modeOf(context);
    return MaterialApp(
      title: 'Todo',
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: themeMode,
      initialRoute: '/',
      onGenerateRoute: onGenerateRoute,
    );
  }
}


