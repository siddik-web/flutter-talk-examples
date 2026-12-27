// Smoke test: adds a task and checks it is shown.
// Uses an in-memory preferences store so no device or plugin channel is needed.
import 'package:flutter/material.dart';
import 'package:flutter_shared_preferences/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  testWidgets('adding a task shows it in the list', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: TodoPage()));
    await tester.pumpAndSettle();

    expect(find.text('Saved To-Do'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Buy milk');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    expect(find.text('Buy milk'), findsOneWidget);
  });
}
