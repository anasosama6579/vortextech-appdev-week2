import '../entities/todo.dart';
import '../repositories/todo_repository.dart';

class AddTodo {
  const AddTodo(this._repository);

  final TodoRepository _repository;

  Future<Todo> call(String title) => _repository.addTodo(title);
}
