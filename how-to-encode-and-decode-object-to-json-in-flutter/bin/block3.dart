import 'dart:convert';

class UserCard extends StatelessWidget {
  final String name;
  final int age;

  UserCard(this.name, this.age);

  @override
  Widget build(BuildContext context) {
    Map<String, dynamic> data = {
      'name': name,
      'age': age,
    };

    String jsonData = jsonEncode(data);

    return Card(
      child: Text(jsonData),
    );
  }
}

