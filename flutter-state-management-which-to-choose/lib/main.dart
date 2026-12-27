import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class Cart extends ChangeNotifier {
  int count = 0;

  void add() {
    count++;
    notifyListeners();
  }
}

void main() => runApp(
      ChangeNotifierProvider(
        create: (_) => Cart(),
        child: const MaterialApp(home: CartPage()),
      ),
    );

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.watch<Cart>().count;
    return Scaffold(
      body: Center(child: Text('Items: $count')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<Cart>().add(),
        child: const Icon(Icons.add_shopping_cart),
      ),
    );
  }
}

