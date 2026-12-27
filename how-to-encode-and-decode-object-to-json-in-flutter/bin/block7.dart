import 'dart:convert';

class Todo {
  String task;
  bool isCompleted;

  Todo(this.task, this.isCompleted);

  Map<String, dynamic> toJson() {
    return {
      'task': task,
      'isCompleted': isCompleted,
    };
  }
}

void main() {
  var todos = [
    Todo('Buy groceries', false),
    Todo('Pay bills', true),
    Todo('Walk the dog', false),
  ];

  String jsonStr = jsonEncode(todos.map((todo) => todo.toJson()).toList());
  print(jsonStr);
}

