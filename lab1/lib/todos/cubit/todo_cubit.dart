
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../api/todo_api.dart';
import '../../models/todo.dart';
import 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(const TodoState());

  int _nextId = 1000;

  Future<void> load() async {
    emit(state.copyWith(loading: true));

    final todos = await fetchTodos(path: '/todos');

    emit(TodoState(todos: todos));
  }

  void add(String title) {
    if (title.trim().isEmpty) return;

    final newTodo = Todo(
      userId: 1,
      id: _nextId++,
      title: title.trim(),
      completed: false,
    );

    emit(state.copyWith(todos: [
      ...state.todos,
      newTodo,
    ]));
  }

  void toggle(int id) {
    emit(state.copyWith(todos: [
      for (final t in state.todos)
        if (t.id == id)
          t.copyWith(completed: !t.completed)
        else
          t,
    ]));
  }

  void remove(int id) {
    emit(state.copyWith(todos: [
      for (final t in state.todos)
        if (t.id != id) t,
    ]));
  }
}
