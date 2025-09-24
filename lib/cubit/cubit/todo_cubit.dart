import 'package:hive/hive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list_cubit/models/todo_model.dart';

class TodoCubit extends Cubit<List<Todo>> {
  late Box<Todo> todosBox;

  TodoCubit() : super([]) {
    todosBox = Hive.box<Todo>('todosBox');
    loadTodos();
  }
  void loadTodos() {
    final todos = todosBox.values.toList();
    emit(todos);
  }

  void _saveTodos() {
    todosBox.clear();
    for (var i = 0; i < state.length; i++) {
      todosBox.put(i, state[i]);
    }
  }

  void addTodo(String title) {
    final todo = Todo(id: DateTime.now().toString(), title: title);
    emit([...state, todo]);
    _saveTodos();
  }

  void editTodo(String id, String newTitle) {
    final newState = state.map((todo) {
      if (todo.id == id) {
        return Todo(
          id: todo.id,
          title: newTitle,
          isCompleted: todo.isCompleted,
        );
      }
      return todo;
    }).toList();
    emit(newState);
    _saveTodos();
  }

  void toggleTodo(String id) {
    final newState = state.map((todo) {
      if (todo.id == id) {
        return Todo(
          id: todo.id,
          title: todo.title,
          isCompleted: !todo.isCompleted,
        );
      }
      return todo;
    }).toList();
    emit(newState);
    _saveTodos();
  }

  void deleteTodo(String id) {
    final newState = state.where((todo) {
      return todo.id != id;
    }).toList();

    emit(newState);
    _saveTodos();
  }

  void deleteAllCompletedTodos() {
    final newState = state.where((todo) {
      return !todo.isCompleted;
    }).toList();

    emit(newState);
    _saveTodos();
  }
}
