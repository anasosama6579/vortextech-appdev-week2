import 'package:uuid/uuid.dart';

import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';
import '../datasources/todo_local_datasource.dart';
import '../models/todo_model.dart';

class TodoRepositoryImpl implements TodoRepository {
  TodoRepositoryImpl(this._localDataSource);

  final TodoLocalDataSource _localDataSource;
  final _uuid = const Uuid();

  @override
  Future<List<Todo>> getTodos() async {
    final todos = await _localDataSource.getTodos();
    todos.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return todos;
  }

  @override
  Future<Todo> addTodo(String title) async {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      throw ArgumentError('Task title cannot be empty');
    }

    final todos = await _localDataSource.getTodos();
    final newTodo = TodoModel(
      id: _uuid.v4(),
      title: trimmedTitle,
      isCompleted: false,
      createdAt: DateTime.now(),
    );

    todos.add(newTodo);
    await _localDataSource.saveTodos(todos);
    return newTodo;
  }

  @override
  Future<Todo> toggleTodo(String id) async {
    final todos = await _localDataSource.getTodos();
    final index = todos.indexWhere((todo) => todo.id == id);

    if (index == -1) {
      throw StateError('Task not found');
    }

    final updated = TodoModel(
      id: todos[index].id,
      title: todos[index].title,
      isCompleted: !todos[index].isCompleted,
      createdAt: todos[index].createdAt,
    );

    todos[index] = updated;
    await _localDataSource.saveTodos(todos);
    return updated;
  }

  @override
  Future<void> deleteTodo(String id) async {
    final todos = await _localDataSource.getTodos();
    todos.removeWhere((todo) => todo.id == id);
    await _localDataSource.saveTodos(todos);
  }
}
