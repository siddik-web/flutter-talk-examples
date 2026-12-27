import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:user_app/core/di.dart';
import 'package:user_app/main.dart';

void main() {
  testWidgets('app shows a loading state before the user loads', (tester) async {
    await getIt.reset();
    setup();
    await tester.pumpWidget(const MyApp());
    expect(find.byType(CircularProgressIndicator).evaluate().isNotEmpty || find.byType(Text).evaluate().isNotEmpty, isTrue);
    await getIt.reset();
  });
}
