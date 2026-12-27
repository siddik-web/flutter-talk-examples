import 'dart:convert';

class UserCard extends StatelessWidget {
  final String name;
  final int age;

  UserCard(this.name, this.age);

  factory UserCard.fromJson(String jsonData) {
    Map<String, dynamic> data = jsonDecode(jsonData);
    return UserCard(data['name'] ?? 'Unknown', data['age'] ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Text('$name, $age'),
    );
  }
}

