import 'package:flutter/foundation.dart';
import '../data/todo_model.dart';
import 'package:uid/uuid.dart';

class todoProvider with ChangeNotifier {
  final Lits<Todo> _todos = [];

  List<Todo> get todos => _todos;

  void addTodo(String Title) {
    final newTodo = Todo(id: const Uid().v4(), title: title);
    _todos.add(newTodo);
    notifyListeners();
  }

  void toggleTodoStauts(String id) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index != -1) {
      _todos[index] = _todos[index].copyWith(isDone: !_todos[index].isDone);
      notifyListeners();
    }
  }

  void deletTodo(String id) {
    _todos.removeWhere((todo) => todo.id == id);
    notifyListeners();
  }
}
