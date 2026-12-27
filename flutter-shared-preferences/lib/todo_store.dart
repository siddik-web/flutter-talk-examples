import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

typedef Todo = ({String title, bool done});

class TodoStore {
  static const _key = 'todos';
  final _prefs = SharedPreferencesAsync();

  Future<List<Todo>> load() async {
    final saved = await _prefs.getStringList(_key) ?? [];
    return saved.map((item) {
      final map = jsonDecode(item) as Map<String, dynamic>;
      return (title: map['title'] as String, done: map['done'] as bool);
    }).toList();
  }

  Future<void> save(List<Todo> todos) {
    return _prefs.setStringList(
      _key,
      todos.map((t) => jsonEncode({'title': t.title, 'done': t.done})).toList(),
    );
  }
}
