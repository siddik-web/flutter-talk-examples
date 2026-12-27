import 'package:flutter_test/flutter_test.dart';
import 'package:go_router_app/main.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('home lists articles and an article route opens', (tester) async {
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
    expect(find.text('Article 1'), findsOneWidget);
    await tester.tap(find.text('Article 2'));
    await tester.pumpAndSettle();
    expect(find.text('Article body'), findsOneWidget);
  });
}
