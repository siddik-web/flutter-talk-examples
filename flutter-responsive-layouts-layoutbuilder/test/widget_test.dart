import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:layout_demo/main.dart';
import 'package:layout_demo/grid.dart';

void main() {
  testWidgets('narrow screen shows only the list', (tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(home: AdaptiveHome()));
    expect(find.text('Message 0'), findsOneWidget);
    expect(find.text('Select a message'), findsNothing);
  });

  testWidgets('wide screen shows list and detail pane', (tester) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(home: AdaptiveHome()));
    expect(find.text('Select a message'), findsOneWidget);
  });

  testWidgets('grid example builds 12 cards', (tester) async {
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: gridExample())));
    expect(find.byType(Card), findsNWidgets(12));
  });
}
