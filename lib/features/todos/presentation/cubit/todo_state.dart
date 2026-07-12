import '../../domain/entities/todo.dart';

class TodoState {
  const TodoState({
    this.todos = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  final List<Todo> todos;
  final bool isLoading;
  final String? errorMessage;

  TodoState copyWith({
    List<Todo>? todos,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return TodoState(
      todos: todos ?? this.todos,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
