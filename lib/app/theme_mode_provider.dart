import 'package:flutter/material.dart';

/// App-wide theme mode (light / dark / system) using an InheritedNotifier.
class ThemeModeController extends ChangeNotifier {
  ThemeMode _mode = ThemeMode.system;
  ThemeMode get mode => _mode;

  void set(ThemeMode mode) {
    if (_mode == mode) return;
    _mode = mode;
    notifyListeners();
  }

  void toggle(Brightness currentBrightness) {
    set(currentBrightness == Brightness.dark ? ThemeMode.light : ThemeMode.dark);
  }
}

class ThemeModeScope extends InheritedNotifier<ThemeModeController> {
  const ThemeModeScope({
    super.key,
    required ThemeModeController controller,
    required super.child,
  }) : super(notifier: controller);

  static ThemeModeController controllerOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ThemeModeScope>()!.notifier!;

  static ThemeMode modeOf(BuildContext context) => controllerOf(context).mode;
}

/// Wraps the app and provides the theme mode controller.
class ThemeModeProvider extends StatefulWidget {
  const ThemeModeProvider({super.key, required this.child});
  final Widget child;

  @override
  State<ThemeModeProvider> createState() => _ThemeModeProviderState();
}

class _ThemeModeProviderState extends State<ThemeModeProvider> {
  final ThemeModeController _controller = ThemeModeController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ThemeModeScope(controller: _controller, child: widget.child);
  }
}


