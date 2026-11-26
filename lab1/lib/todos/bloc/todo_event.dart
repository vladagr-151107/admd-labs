
sealed class TodoEvent {}

class LoadTodos extends TodoEvent {}

class AddTodo extends TodoEvent {
  final String title;

  AddTodo(this.title);
}

class ToggleTodo extends TodoEvent {
  final int id;

  ToggleTodo(this.id);
}

class RemoveTodo extends TodoEvent {
  final int id;

  RemoveTodo(this.id);
}
