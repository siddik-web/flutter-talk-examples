import 'dart:convert';

class Todo {
  String task;
  bool isCompleted;

  Todo(this.task, this.isCompleted);

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      json['task'] ?? 'Unknown',
      json['isCompleted'] ?? false,
    );
  }
}

void main() {
  String jsonStr = '[{"task": "Buy groceries", "isCompleted": false}, {"task": "Pay bills", "isCompleted": true}, {"task": "Walk the dog", "isCompleted": false}]';
  List<dynamic> jsonList = jsonDecode(jsonStr);
  var todos = jsonList.map((json) => Todo.fromJson(json)).toList();

  for (var todo in todos) {
    print('Task: ${todo.task}, Completed: ${todo.isCompleted}');
  }
}

