import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/add_todo.dart';
import '../../domain/usecases/delete_todo.dart';
import '../../domain/usecases/get_todos.dart';
import '../../domain/usecases/toggle_todo.dart';
import 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit({
    required GetTodos getTodos,
    required AddTodo addTodo,
    required ToggleTodo toggleTodo,
    required DeleteTodo deleteTodo,
  })  : _getTodos = getTodos,
        _addTodo = addTodo,
        _toggleTodo = toggleTodo,
        _deleteTodo = deleteTodo,
        super(const TodoState(isLoading: true)) {
    loadTodos();
  }

  final GetTodos _getTodos;
  final AddTodo _addTodo;
  final ToggleTodo _toggleTodo;
  final DeleteTodo _deleteTodo;

  Future<void> loadTodos() async {
    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      final todos = await _getTodos();
      emit(TodoState(todos: todos));
    } catch (_) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Could not load tasks',
        ),
      );
    }
  }

  Future<bool> addTodo(String title) async {
    if (title.trim().isEmpty) return false;

    try {
      final newTodo = await _addTodo(title);
      emit(TodoState(todos: [newTodo, ...state.todos]));
      return true;
    } catch (_) {
      emit(state.copyWith(errorMessage: 'Could not add task'));
      return false;
    }
  }

  Future<void> toggleTodo(String id) async {
    try {
      final updated = await _toggleTodo(id);
      emit(
        TodoState(
          todos: state.todos
              .map((todo) => todo.id == id ? updated : todo)
              .toList(),
        ),
      );
    } catch (_) {
      emit(state.copyWith(errorMessage: 'Could not update task'));
    }
  }

  Future<void> deleteTodo(String id) async {
    try {
      await _deleteTodo(id);
      emit(
        TodoState(
          todos: state.todos.where((todo) => todo.id != id).toList(),
        ),
      );
    } catch (_) {
      emit(state.copyWith(errorMessage: 'Could not delete task'));
    }
  }

  void clearError() {
    if (state.errorMessage != null) {
      emit(state.copyWith(clearError: true));
    }
  }
}
