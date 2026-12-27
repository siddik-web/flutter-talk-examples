import 'dart:convert';

class Person {
  String name;
  int age;

  Person(this.name, this.age);

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'age': age,
    };
  }
}

void main() {
  var person = Person('John Doe', 30);
  String jsonStr = jsonEncode(person.toJson());
  print(jsonStr);
}

