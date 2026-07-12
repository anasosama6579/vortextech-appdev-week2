import 'package:shared_preferences/shared_preferences.dart';

import '../../features/todos/data/datasources/todo_local_datasource.dart';
import '../../features/todos/data/repositories/todo_repository_impl.dart';
import '../../features/todos/domain/usecases/add_todo.dart';
import '../../features/todos/domain/usecases/delete_todo.dart';
import '../../features/todos/domain/usecases/get_todos.dart';
import '../../features/todos/domain/usecases/toggle_todo.dart';
import '../../features/todos/presentation/cubit/todo_cubit.dart';

class AppDependencies {
  AppDependencies._({
    required this.getTodos,
    required this.addTodo,
    required this.toggleTodo,
    required this.deleteTodo,
  });

  final GetTodos getTodos;
  final AddTodo addTodo;
  final ToggleTodo toggleTodo;
  final DeleteTodo deleteTodo;

  TodoCubit createTodoCubit() {
    return TodoCubit(
      getTodos: getTodos,
      addTodo: addTodo,
      toggleTodo: toggleTodo,
      deleteTodo: deleteTodo,
    );
  }

  static Future<AppDependencies> init() async {
    final prefs = await SharedPreferences.getInstance();
    final localDataSource = TodoLocalDataSourceImpl(prefs);
    final repository = TodoRepositoryImpl(localDataSource);

    return AppDependencies._(
      getTodos: GetTodos(repository),
      addTodo: AddTodo(repository),
      toggleTodo: ToggleTodo(repository),
      deleteTodo: DeleteTodo(repository),
    );
  }
}
