import 'dart:convert';

class Address {
  String street;
  String city;

  Address(this.street, this.city);

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(json['street'] ?? 'Unknown', json['city'] ?? 'Unknown');
  }
}

class Person {
  String name;
  int age;
  Address address;

  Person(this.name, this.age, this.address);

  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(
      json['name'] ?? 'Unknown',
      json['age'] ?? 0,
      Address.fromJson(json['address']),
    );
  }
}

void main() {
  String jsonStr = '{"name": "Jane Doe", "age": 25, "address": {"street": "456 Park Ave", "city": "Townsville"}}';
  Map<String, dynamic> jsonMap = jsonDecode(jsonStr);
  var person = Person.fromJson(jsonMap);
  print('Name: ${person.name}, Age: ${person.age}, Address: ${person.address.street}, ${person.address.city}');
}

