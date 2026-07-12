import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theming/app_styles.dart';
import '../cubit/todo_cubit.dart';
import '../cubit/todo_state.dart';
import '../widgets/add_todo_field.dart';
import '../widgets/todo_list_item.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Future<void> _handleAdd() async {
    final added = await context.read<TodoCubit>().addTodo(_textController.text);
    if (added && mounted) {
      _textController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TodoCubit, TodoState>(
      listenWhen: (previous, current) =>
          current.errorMessage != null &&
          current.errorMessage != previous.errorMessage,
      listener: (context, state) {
        final message = state.errorMessage;
        if (message == null) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
        context.read<TodoCubit>().clearError();
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('My Tasks'),
          ),
          body: Column(
            children: [
              AddTodoField(
                controller: _textController,
                onAdd: _handleAdd,
              ),
              Expanded(child: _buildBody(state)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBody(TodoState state) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.todos.isEmpty) {
      return Center(
        child: Text(
          'No tasks yet.\nAdd one above to get started.',
          textAlign: TextAlign.center,
          style: AppStyles.emptyStateStyle(Theme.of(context).textTheme.bodyMedium),
        ),
      );
    }

    return ListView.builder(
      itemCount: state.todos.length,
      itemBuilder: (context, index) {
        final todo = state.todos[index];
        final cubit = context.read<TodoCubit>();

        return TodoListItem(
          todo: todo,
          onToggle: () => cubit.toggleTodo(todo.id),
          onDelete: () => cubit.deleteTodo(todo.id),
        );
      },
    );
  }
}
