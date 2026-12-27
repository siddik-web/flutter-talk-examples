// Live check: sends a real prompt to the local Ollama server (localhost:11434, model qwen2.5:0.5b)
// and waits for the reply. Needs `ollama serve` running and the model pulled.
// Test-only: HttpOverrides is cleared so the test makes real HTTP calls.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_ai_app_with_ollama/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUpAll(() {
    HttpOverrides.global = null;
  });

  testWidgets('sends a prompt to Ollama and shows a real reply', (tester) async {
    await tester.pumpWidget(MyApp());

    await tester.enterText(find.byType(TextField), 'Explain AI in one sentence.');
    await tester.tap(find.byIcon(Icons.send));
    await tester.pump();

    // Poll the real HTTP call until the reply appears (up to ~90 seconds).
    var reply = '';
    for (var i = 0; i < 180 && reply.isEmpty; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 500)));
      await tester.pump();
      final aiTexts = tester
          .widgetList<Text>(find.textContaining('AI: '))
          .map((t) => t.data ?? '')
          .where((s) => s.isNotEmpty);
      if (aiTexts.isNotEmpty) reply = aiTexts.first;
    }

    // ignore: avoid_print
    print('REPLY: $reply');
    expect(reply, isNotEmpty);
    expect(reply, isNot(contains('Failed to connect')));
    expect(reply, isNot(contains('Error generating')));
    expect(reply.length, greaterThan('AI: '.length));
  });
}
