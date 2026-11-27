
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';

import 'todos/todo_repository.dart';
import 'todos/bloc/todo_bloc.dart';
import 'todos/bloc/todo_event.dart';
import 'screens/todo_screen.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => TodoBloc(
        TodoRepository(Dio()),
      )..add(LoadTodos()),
      child: const TodoApp(),
    ),
  );
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const TodoScreen(),
    );
  }
}
