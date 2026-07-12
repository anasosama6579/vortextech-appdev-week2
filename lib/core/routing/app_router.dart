import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../di/app_dependencies.dart';
import '../../features/todos/presentation/pages/todo_page.dart';
import 'routes.dart';

class AppRouter {
  AppRouter(this._dependencies);

  final AppDependencies _dependencies;

  String get initialRoute => Routes.todo;

  Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.todo:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => BlocProvider(
            create: (_) => _dependencies.createTodoCubit(),
            child: const TodoPage(),
          ),
        );
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => BlocProvider(
            create: (_) => _dependencies.createTodoCubit(),
            child: const TodoPage(),
          ),
        );
    }
  }
}
