import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:material_ui/material_ui.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // Added for local testing only (off by default): use the Realtime Database emulator.
  // 10.0.2.2 is the Android emulator's alias for the host machine.
  if (const bool.fromEnvironment('USE_FIREBASE_EMULATOR')) {
    FirebaseDatabase.instance.useDatabaseEmulator('10.0.2.2', 9000);
  }
  runApp(const MaterialApp(home: ItemsPage()));
}

class ItemsPage extends StatefulWidget {
  const ItemsPage({super.key});

  @override
  State<ItemsPage> createState() => _ItemsPageState();
}

class _ItemsPageState extends State<ItemsPage> {
  final _items = FirebaseDatabase.instance.ref('items');
  late final Stream<DatabaseEvent> _stream = _items.onValue;
  final _controller = TextEditingController();

  Future<void> _create() async {
    final name = _controller.text.trim();
    if (name.isEmpty) return;
    _controller.clear();
    await _items.push().set({'name': name, 'done': false});
  }

  Future<void> _setDone(String id, bool done) =>
      _items.child(id).update({'done': done});

  Future<void> _delete(String id) => _items.child(id).remove();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Items')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: 'New item'),
              onSubmitted: (_) => _create(),
            ),
          ),
          Expanded(
            child: StreamBuilder<DatabaseEvent>(
              stream: _stream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Center(child: Text('Could not load items'));
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final rows = snapshot.data!.snapshot.children.toList();
                return ListView.builder(
                  itemCount: rows.length,
                  itemBuilder: (context, i) {
                    final id = rows[i].key!;
                    final item = rows[i].value as Map;
                    return CheckboxListTile(
                      title: Text(item['name'] as String),
                      value: item['done'] as bool,
                      onChanged: (v) => _setDone(id, v ?? false),
                      secondary: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => _delete(id),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
