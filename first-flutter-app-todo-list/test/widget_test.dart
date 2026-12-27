// Smoke test: add a task, check it appears, then delete it.
import 'package:flutter/material.dart';
import 'package:first_flutter_app_todo_list/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('adds and deletes a task', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => TodoModel(),
        child: const MaterialApp(home: TodoPage()),
      ),
    );

    await tester.enterText(find.byType(TextField), 'Buy milk');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(find.text('Buy milk'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pump();
    expect(find.text('Buy milk'), findsNothing);
  });
}
