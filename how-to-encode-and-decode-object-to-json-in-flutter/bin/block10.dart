import 'dart:convert';

void main() {
  String jsonStr = '"2023-07-22T15:30:00.000Z"';
  String dateString = jsonDecode(jsonStr);
  var date = DateTime.parse(dateString);
  print(date);
}