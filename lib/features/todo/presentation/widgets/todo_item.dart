import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/todo_provider.dart';
import '../../data/todo_model.dart';

class TodoItem extends StatelessWidget {
  final Todo todo;

  const TodoItem({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    final todoProvider = context.read<TodoProvider>();

    return ListTile(
      title: Text(
        todo.title,
        style: TextStyle(
          decoration: todo.isDone ? TextDecoration.lineThrough : null,
        ),
      ),
      leading: Checkbox(
        value: todo.isDone,
        onChanged: (_) => todoProvider.toggleTodoStatus(todo.id),
      ),
      trailing: IconButton(
        icon: const Icon(Icons.delete),
        onPressed: () => todoProvider.deleteTodo(todo.id),
      ),
    );
  }
}
