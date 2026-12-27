// Smoke test: the app renders and sends a message.
// Runs without a model: when no Ollama server answers, the app shows the connection-error message.
import 'package:flutter/material.dart';
import 'package:flutter_ai_app_with_ollama/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders chat screen and reports a connection failure', (tester) async {
    await tester.pumpWidget(MyApp());
    expect(find.text('Flutter AI Chat'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Hello');
    await tester.tap(find.byIcon(Icons.send));
    await tester.pumpAndSettle();

    expect(find.text('You: Hello'), findsOneWidget);
    expect(find.textContaining('AI: '), findsOneWidget);
  });
}
