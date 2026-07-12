import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/todo_model.dart';

abstract class TodoLocalDataSource {
  Future<List<TodoModel>> getTodos();

  Future<void> saveTodos(List<TodoModel> todos);
}

class TodoLocalDataSourceImpl implements TodoLocalDataSource {
  TodoLocalDataSourceImpl(this._prefs);

  static const _storageKey = 'todos';

  final SharedPreferences _prefs;

  @override
  Future<List<TodoModel>> getTodos() async {
    final raw = _prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return [];
    }

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => TodoModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> saveTodos(List<TodoModel> todos) async {
    final encoded = jsonEncode(todos.map((todo) => todo.toJson()).toList());
    await _prefs.setString(_storageKey, encoded);
  }
}
