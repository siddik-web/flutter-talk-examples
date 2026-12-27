import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

typedef Quote = ({String text, String author});

const quotes = <Quote>[
  (text: 'Simplicity is prerequisite for reliability.', author: 'Edsger W. Dijkstra'),
  (text: 'Talk is cheap. Show me the code.', author: 'Linus Torvalds'),
  (text: 'Premature optimization is the root of all evil.', author: 'Donald Knuth'),
];

void main() => runApp(const MaterialApp(home: QuotePage()));

class QuotePage extends StatefulWidget {
  const QuotePage({super.key});

  @override
  State<QuotePage> createState() => _QuotePageState();
}

class _QuotePageState extends State<QuotePage> {
  final _favourites = <int>{};

  Future<void> _copy(Quote q) async {
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(ClipboardData(text: '"' + q.text + '" - ' + q.author));
    messenger.showSnackBar(const SnackBar(content: Text('Quote copied')));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Quote Book')),
      body: PageView.builder(
        itemCount: quotes.length,
        itemBuilder: (context, i) {
          final q = quotes[i];
          final liked = _favourites.contains(i);
          return Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(q.text, style: theme.headlineMedium, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                Text(q.author, style: theme.titleMedium),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      tooltip: 'Copy quote',
                      icon: const Icon(Icons.copy),
                      onPressed: () => _copy(q),
                    ),
                    IconButton(
                      tooltip: liked ? 'Remove favourite' : 'Add favourite',
                      icon: Icon(liked ? Icons.favorite : Icons.favorite_border),
                      onPressed: () => setState(
                        () => liked ? _favourites.remove(i) : _favourites.add(i),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}