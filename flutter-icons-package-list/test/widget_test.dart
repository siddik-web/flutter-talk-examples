import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:icons_demo/main.dart';

void main() {
  testWidgets('icons page renders', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: IconsPage()));
    expect(find.byType(Icon), findsWidgets);
  });
}
