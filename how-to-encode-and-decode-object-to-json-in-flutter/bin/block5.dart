import 'dart:convert';

class Address {
  String street;
  String city;

  Address(this.street, this.city);

  Map<String, dynamic> toJson() {
    return {
      'street': street,
      'city': city,
    };
  }
}

class Person {
  String name;
  int age;
  Address address;

  Person(this.name, this.age, this.address);

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'age': age,
      'address': address.toJson(),
    };
  }
}

void main() {
  var address = Address('123 Main St', 'Cityville');
  var person = Person('John Doe', 30, address);
  String jsonStr = jsonEncode(person.toJson());
  print(jsonStr);
}

