
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../todos/cubit/todo_cubit.dart';
import '../todos/cubit/todo_state.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final TextEditingController _input = TextEditingController();

  void _add() {
    context.read<TodoCubit>().add(_input.text);
    _input.clear();
  }

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo List'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: _input,
              decoration: const InputDecoration(
                labelText: 'New todo',
              ),
              onSubmitted: (_) => _add(),
            ),
          ),
          Expanded(
            child: BlocBuilder<TodoCubit, TodoState>(
              builder: (context, state) {
                if (state.loading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                return ListView.builder(
                  itemCount: state.todos.length,
                  itemBuilder: (context, index) {
                    final todo = state.todos[index];

                    return Dismissible(
                      key: ValueKey(todo.id),
                      onDismissed: (_) {
                        context.read<TodoCubit>().remove(todo.id);
                      },
                      child: Card(
                        child: ListTile(
                          leading: Checkbox(
                            value: todo.completed,
                            onChanged: (_) {
                              context.read<TodoCubit>().toggle(todo.id);
                            },
                          ),
                          title: Text(todo.title),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _add,
        child: const Icon(Icons.add),
      ),
    );
  }
}
