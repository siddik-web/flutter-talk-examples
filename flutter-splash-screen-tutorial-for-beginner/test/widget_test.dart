import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:splash_demo/main.dart';

void main() {
  testWidgets('splash then home screen', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.runAsync(() => Future.delayed(const Duration(seconds: 4)));
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(find.text('Welcome to the App!'), findsOneWidget);
  });
}
