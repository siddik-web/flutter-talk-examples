import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:custom_font_demo/main.dart';

void main() {
  testWidgets('custom font samples render', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Hello World!'), findsWidgets);
  });
}
