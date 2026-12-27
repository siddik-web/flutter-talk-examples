import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:animations_demo/main.dart';

void main() {
  testWidgets('fade-in page shows the greeting', (tester) async {
    await tester.pumpWidget(MyApp());
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Hello, Flutter!'), findsWidgets);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('scale button page renders', (tester) async {
    await tester.pumpWidget(MaterialApp(home: ScaleButtonAnimationPage()));
    await tester.pump(const Duration(seconds: 2));
    expect(find.byType(ScaleButtonAnimationPage), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('colour change page renders', (tester) async {
    await tester.pumpWidget(MaterialApp(home: ColorChangeAnimationPage()));
    await tester.pump(const Duration(seconds: 2));
    expect(find.byType(ColorChangeAnimationPage), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });
}
