import 'dart:convert';

void main() {
  var now = DateTime.now();
  String jsonStr = jsonEncode(now.toIso8601String());
  print(jsonStr);
}

