import 'package:material_ui/material_ui.dart';

class AdaptiveHome extends StatelessWidget {
  const AdaptiveHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inbox')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 600) return const MessageList();

          return const Row(
            children: [
              SizedBox(width: 300, child: MessageList()),
              VerticalDivider(width: 1),
              Expanded(child: Center(child: Text('Select a message'))),
            ],
          );
        },
      ),
    );
  }
}

class MessageList extends StatelessWidget {
  const MessageList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 20,
      itemBuilder: (context, i) => ListTile(title: Text('Message $i')),
    );
  }
}



void main() => runApp(MaterialApp(home: AdaptiveHome()));
