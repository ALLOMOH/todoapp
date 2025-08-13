import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/todo_provider.dart';
import '../widgets/todo_item.dart';
import 'add_todo_page.dart';

class TodoListPage extends StatelessWidget {
  const TodoListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final todoProvider = context.watch<TodoProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text("Mes Tâches")),
      body: ListView.builder(
        itemCount: todoProvider.todos.length,
        itemBuilder: (context, index) {
          final todo = todoProvider.todos[index];
          return TodoItem(todo: todo);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context,
            MaterialPageRoute(builder: (_) => const AddTodoPage()));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
