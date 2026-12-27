import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:material_ui/material_ui.dart';
import 'firebase_options.dart';

// Must be a top-level function.
@pragma('vm:entry-point')
Future<void> onBackground(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  debugPrint('Background message: ' + (message.messageId ?? ''));
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(onBackground);
  runApp(const MaterialApp(home: PushPage()));
}

class PushPage extends StatefulWidget {
  const PushPage({super.key});

  @override
  State<PushPage> createState() => _PushPageState();
}

class _PushPageState extends State<PushPage> {
  String _last = 'No messages yet';

  @override
  void initState() {
    super.initState();
    _setUp();
  }

  Future<void> _setUp() async {
    final messaging = FirebaseMessaging.instance;
    await messaging.requestPermission();

    FirebaseMessaging.onMessage.listen(_show);
    FirebaseMessaging.onMessageOpenedApp.listen(_show);

    final initial = await messaging.getInitialMessage();
    if (initial != null) _show(initial);

    if (defaultTargetPlatform == TargetPlatform.iOS &&
        await messaging.getAPNSToken() == null) {
      return; // APNs is not ready yet, so try again later.
    }
    debugPrint('FCM token: ' + (await messaging.getToken() ?? 'none'));
  }

  void _show(RemoteMessage message) {
    if (!mounted) return;
    setState(() => _last = message.notification?.title ?? 'Data message');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Push notifications')),
      body: Center(child: Text(_last)),
    );
  }
}
