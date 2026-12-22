# ADR-001: Riverpod, go_router and a repository boundary

Status: Accepted

## Context
Two screens (list, form) share one list of todos. The list must update after
an edit, and Undo needs to put a deleted item back. We want to test the logic
without a phone.

## Options
1. setState and pass data down
2. Riverpod (Notifier)
3. BLoC

## Decision
- State: Riverpod `Notifier<List<Todo>>`. The form's text fields stay local state.
- Routing: go_router. `/` is the list; `/todo/new` and `/todo/:id` are the
  detail screen (`todo/new` is declared first so "new" is not read as an id).
  `push` is used because the detail screen is a step we close.
- Structure: domain (`Todo`, `TodoRepository`), data (in-memory repository),
  presentation (screens, notifier). One provider chooses the repository.

## Consequences
+ Logic tested in milliseconds (`test/todos_notifier_test.dart`).
+ A real database only changes one provider line.
- More files than a single `setState` app, and `watch/read` must be learned.
- Todos are lost on restart (in-memory only); persistence is a next step.
