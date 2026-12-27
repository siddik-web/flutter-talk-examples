// Smoke test: the shop screen renders its buy button. Does not call Firebase or Stripe.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:how_to_integrate_stripe_payment_gateway_in_flutter/main.dart';

void main() {
  testWidgets('shop screen shows the buy button', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ShopPage()));
    expect(find.text('Shop'), findsOneWidget);
    expect(find.text('Buy ebook'), findsOneWidget);
  });
}
