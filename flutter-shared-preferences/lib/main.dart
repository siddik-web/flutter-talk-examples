import 'package:material_ui/material_ui.dart';
import 'todo_store.dart';

void main() => runApp(const MaterialApp(home: TodoPage()));

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final _store = TodoStore();
  final _controller = TextEditingController();
  List<Todo> _todos = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final todos = await _store.load();
    if (!mounted) return;
    setState(() {
      _todos = todos;
      _loading = false;
    });
  }

  void _change(VoidCallback update) {
    setState(update);
    _store.save(_todos);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Saved To-Do')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: 'New task'),
              onSubmitted: (text) {
                if (text.trim().isEmpty) return;
                _change(() => _todos.add((title: text.trim(), done: false)));
                _controller.clear();
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _todos.length,
              itemBuilder: (context, i) => CheckboxListTile(
                title: Text(_todos[i].title),
                value: _todos[i].done,
                onChanged: (v) => _change(
                  () => _todos[i] = (title: _todos[i].title, done: v ?? false),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
