import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hello_flutter/main.dart';

void main() {
  testWidgets('hello screen renders', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Hello Flutter 2025!'), findsOneWidget);
  });
}
