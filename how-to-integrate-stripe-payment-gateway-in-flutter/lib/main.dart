import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'payments.dart';

Future<void> main() async {
  await initPayments();
  // Added for local testing only (off by default): use the Auth and Functions emulators
  // and sign in anonymously, because the post's pay() needs a signed-in user.
  // 10.0.2.2 is the Android emulator's alias for the host machine.
  if (const bool.fromEnvironment('USE_FIREBASE_EMULATOR')) {
    await FirebaseAuth.instance.useAuthEmulator('10.0.2.2', 9099);
    FirebaseFunctions.instance.useFunctionsEmulator('10.0.2.2', 5001);
    // Drop any refresh token left from a previous emulator session (INVALID_REFRESH_TOKEN).
    await FirebaseAuth.instance.signOut();
    await FirebaseAuth.instance.signInAnonymously();
  }
  runApp(const MaterialApp(home: ShopPage()));
}

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  String _status = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shop')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () async {
                final message = await pay('ebook');
                setState(() => _status = message);
              },
              child: const Text('Buy ebook'),
            ),
            Text(_status),
          ],
        ),
      ),
    );
  }
}
