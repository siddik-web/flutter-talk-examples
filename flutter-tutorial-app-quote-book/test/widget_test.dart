import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quote_book/main.dart';

void main() {
  testWidgets('quote page renders', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: QuotePage()));
    expect(find.byType(QuotePage), findsOneWidget);
  });
}
