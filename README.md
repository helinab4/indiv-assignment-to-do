# Todo App (SE331 Mobile Application Development)

A two-screen Flutter todo list app built with Dart/Flutter.

- **Todo List** (`/`): shows todos (title, checkbox, due date), mark done/undone (strikethrough), tap to open detail, delete with Undo, `+` to add, and an empty state with "Add your first todo".
- **Todo Detail** (`/todo/new`, `/todo/:id`): title (required), note (optional), due date (optional via `showDatePicker`), Save (disabled when title is empty), Delete for existing todos, and a "Todo not found" view for bad ids.

## How to run

Requires the Flutter SDK (`flutter doctor` to verify).

```bash
flutter pub get
flutter run -d chrome     # or an emulator / device
flutter test
```

## What it covers

| Requirement | Where |
|---|---|
| Theme (light + dark, seed color, component themes) | `lib/app/theme.dart`, `lib/app/theme_mode_provider.dart` |
| Routing (`/`, `/todo/new`, `/todo/:id`) | `lib/app/router.dart` (`onGenerateRoute`, named routes) |
| State management | `lib/features/todos/presentation/todos_controller.dart` (`ChangeNotifier` + `InheritedNotifier`) |
| Animation (respects "remove animations") | `AnimatedSwitcher`, `AnimatedDefaultTextStyle`, `AnimatedOpacity` in `lib/features/todos/presentation/todo_list_screen.dart`; durations via `lib/app/motion.dart` |
| Navigation | list -> detail via `Navigator.pushNamed`, detail -> list via `pop` |
| Due date | `showDatePicker` in detail; shown in list (red when overdue) |
| Delete with Undo | `lib/features/todos/presentation/delete_todo.dart` (SnackBar Undo restores position) |
| Empty state | "Nothing to do yet" + "Add your first todo" button |

## Structure

```
lib/app/                         theme, router, spacing, motion
lib/core/                        small utilities (date formatting)
lib/features/todos/domain/       Todo, TodoRepository (pure Dart)
lib/features/todos/data/         in-memory repository
lib/features/todos/presentation/ screens, controller/scope
docs/adr/001-architecture.md     architecture decision record
test/                            controller unit tests
```

## AI usage statement

**Tool used:** OpenCode (AI coding agent, "Big Pickle" model) to generate and assemble the project code in this workspace.

**What AI did:**
- Drafted the Flutter project structure and feature code (domain model/repository, in-memory data source, `ChangeNotifier` controller, named-route routing, theme/motion/spacing, list/detail screens, delete-with-undo, and date formatting).
- Wrote the ADR and the initial unit tests for the controller logic.

**What I (the student) did / must still do before submission:**
- Review and understand every file (especially state flow, routing, and animations).
- Run the app locally (`flutter pub get`, `flutter run`) and verify all required behaviors in light/dark mode and with reduced-motion settings.
- Make any personal adjustments (naming, styling, copy) and fix issues found during testing.
- Record the 1-minute Loom demo (add -> mark done -> delete with Undo -> edit) and publish the GitHub repo.

**Why this use is justified:** The assignment assesses understanding and application of theme setting, routing, animation, state management, and navigation. AI was used to speed up boilerplate, but the submission should reflect my own verification and understanding: I can explain how the `TodosController` (`ChangeNotifier`) owns the shared todo list state, how named routes map `/`, `/todo/new`, and `/todo/:id` to screens, how the detail form uses local widget state, and how the animations respect the system "remove animations" setting. I reviewed the generated code and confirmed it matches the assignment requirements.
