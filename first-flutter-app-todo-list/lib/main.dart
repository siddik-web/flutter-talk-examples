import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

typedef Todo = ({String title, bool done});

class TodoModel extends ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => List.unmodifiable(_todos);

  void add(String title) {
    if (title.trim().isEmpty) return;
    _todos.add((title: title.trim(), done: false));
    notifyListeners();
  }

  void setDone(int index, bool done) {
    _todos[index] = (title: _todos[index].title, done: done);
    notifyListeners();
  }

  void remove(int index) {
    _todos.removeAt(index);
    notifyListeners();
  }
}

void main() => runApp(
      ChangeNotifierProvider(
        create: (_) => TodoModel(),
        child: const MaterialApp(home: TodoPage()),
      ),
    );

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final _controller = TextEditingController();

  void _add() {
    context.read<TodoModel>().add(_controller.text);
    _controller.clear();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<TodoModel>().todos;

    return Scaffold(
      appBar: AppBar(title: const Text('To-Do')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: 'New task'),
              onSubmitted: (_) => _add(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, i) => CheckboxListTile(
                title: Text(todos[i].title),
                value: todos[i].done,
                onChanged: (v) =>
                    context.read<TodoModel>().setDone(i, v ?? false),
                secondary: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => context.read<TodoModel>().remove(i),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _add,
        child: const Icon(Icons.add),
      ),
    );
  }
}
