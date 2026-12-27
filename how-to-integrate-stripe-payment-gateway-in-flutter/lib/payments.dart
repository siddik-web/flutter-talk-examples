import 'package:flutter/widgets.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'firebase_options.dart';

Future<void> initPayments() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // Publishable key comes from a build define (.env), not hardcoded.
  Stripe.publishableKey = const String.fromEnvironment('STRIPE_PUBLISHABLE_KEY', defaultValue: 'pk_test_your_key');
  await Stripe.instance.applySettings();
}

Future<String> pay(String productId) async {
  try {
    final result = await FirebaseFunctions.instance
        .httpsCallable('createPaymentIntent')
        .call({'productId': productId});

    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        paymentIntentClientSecret: result.data['clientSecret'] as String,
        merchantDisplayName: 'Flutter Talk',
      ),
    );
    await Stripe.instance.presentPaymentSheet();
    return 'Payment complete';
  } on StripeException catch (e) {
    return e.error.localizedMessage ?? 'Payment cancelled';
  } on FirebaseFunctionsException catch (e) {
    return e.message ?? 'Server error';
  }
}
