import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/user_model.dart';

class UserRemoteDataSource {
  final http.Client client;

  UserRemoteDataSource(this.client);

  Future<UserModel> fetchUser(String id) async {
    final response = await client.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users/$id'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to load user $id');
    }
    return UserModel.fromJson(json.decode(response.body) as Map<String, dynamic>);
  }
}
