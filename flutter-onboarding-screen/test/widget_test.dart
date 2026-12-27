import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onboarding_ui/main.dart';

void main() {
  testWidgets('app builds', (tester) async {
    await tester.pumpWidget(MyApp());
    expect(find.byType(MyApp), findsOneWidget);
    await tester.pump(const Duration(seconds: 10));
    // Dispose the repeating animations so no timers are left pending.
    await tester.pumpWidget(const SizedBox());
  });
}
