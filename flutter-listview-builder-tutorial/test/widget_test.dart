import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:listview_demo/main.dart';

void main() {
  testWidgets('home page renders', (tester) async {
    await tester.pumpWidget(MaterialApp(home: HomePage()));
    expect(find.byType(HomePage), findsOneWidget);
  });
}
