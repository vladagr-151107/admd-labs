
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/todo.dart';
import '../todo_repository.dart';
import 'todo_event.dart';
import 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc(this._repo) : super(const TodoState()) {
    on<LoadTodos>(_onLoad);
    on<AddTodo>(_onAdd);
    on<ToggleTodo>(_onToggle);
    on<RemoveTodo>(_onRemove);
  }

  final TodoRepository _repo;

  int _nextId = 1000;

  Future<void> _onLoad(
      LoadTodos event,
      Emitter<TodoState> emit,
      ) async {
    emit(state.copyWith(loading: true));

    final todos = await _repo.fetchTodos();

    emit(TodoState(todos: todos));
  }

  void _onAdd(
      AddTodo event,
      Emitter<TodoState> emit,
      ) {
    if (event.title.trim().isEmpty) return;

    final newTodo = Todo(
      userId: 1,
      id: _nextId++,
      title: event.title.trim(),
      completed: false,
    );

    emit(state.copyWith(todos: [
      ...state.todos,
      newTodo,
    ]));
  }

  void _onToggle(
      ToggleTodo event,
      Emitter<TodoState> emit,
      ) {
    emit(state.copyWith(todos: [
      for (final t in state.todos)
        if (t.id == event.id)
          t.copyWith(completed: !t.completed)
        else
          t,
    ]));
  }

  void _onRemove(
      RemoveTodo event,
      Emitter<TodoState> emit,
      ) {
    emit(state.copyWith(todos: [
      for (final t in state.todos)
        if (t.id != event.id) t,
    ]));
  }
}
