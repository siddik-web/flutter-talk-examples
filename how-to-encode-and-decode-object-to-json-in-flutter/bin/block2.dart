import 'dart:convert';

class Person {
  String name;
  int age;

  Person(this.name, this.age);

  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(
      json['name'] ?? 'Unknown',
      json['age'] ?? 0,
    );
  }
}

void main() {
  String jsonStr = '{"name": "Jane Doe", "age": 25}';
  Map<String, dynamic> jsonMap = jsonDecode(jsonStr);
  var person = Person.fromJson(jsonMap);
  print('Name: ${person.name}, Age: ${person.age}');
}

