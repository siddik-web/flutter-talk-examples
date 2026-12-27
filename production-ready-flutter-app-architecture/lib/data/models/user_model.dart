import '../../domain/entities/user.dart';

class UserModel {
  final String id;
  final String name;

  UserModel({required this.id, required this.name});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(id: json['id'].toString(), name: json['name'] as String);
  }

  User toEntity() => User(id: id, name: name);
}
