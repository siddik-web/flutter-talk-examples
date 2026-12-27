import 'package:flutter_test/flutter_test.dart';
import 'package:cart_demo/counter_cubit.dart';
import 'package:cart_demo/main.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('provider cart counts taps', (tester) async {
    await tester.pumpWidget(ChangeNotifierProvider(
      create: (_) => Cart(),
      child: const MaterialApp(home: CartPage()),
    ));
    expect(find.text('Items: 0'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.add_shopping_cart));
    await tester.pump();
    expect(find.text('Items: 1'), findsOneWidget);
  });

  test('cubit increments its state', () {
    final c = CounterCubit();
    c.increment();
    expect(c.state, 1);
    c.close();
  });
}
