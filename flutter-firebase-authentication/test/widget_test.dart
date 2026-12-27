// Smoke test: the sign-in screen renders its fields and buttons.
// Renders SignInPage directly, so no Firebase connection is needed.
import 'package:flutter/material.dart';
import 'package:flutter_firebase_authentication/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('sign-in screen shows email, password and buttons', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SignInPage()));
    expect(find.text('Sign in'), findsWidgets);
    expect(find.text('Create account'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Email'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Password'), findsOneWidget);
  });
}
