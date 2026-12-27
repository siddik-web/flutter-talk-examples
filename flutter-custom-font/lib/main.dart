import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Custom Fonts in Flutter",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Raleway'),
      home: Scaffold(
        appBar: AppBar(title: const Text("Custom Fonts in Flutter")),
        body: const MyCustomFont(),
      ),
    );
  }
}

class MyCustomFont extends StatelessWidget {
  const MyCustomFont({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(children: <Widget>[
        Text(
          "Hello World!",
          style: TextStyle(
            decoration: TextDecoration.none,
            fontFamily: 'Roboto',
            fontSize: 50,
          ),
        ),
        Text(
          "Hello World!",
          style: TextStyle(
            decoration: TextDecoration.none,
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w700,
            fontSize: 50,
          ),
        ),
        Text(
          "Hello World!",
          style: TextStyle(
            decoration: TextDecoration.none,
            fontFamily: 'Raleway',
            fontSize: 50,
          ),
        ),
        Text(
          "Hello World!",
          style: TextStyle(
            decoration: TextDecoration.none,
            fontFamily: 'Raleway',
            fontSize: 50,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          "Hello World!",
          style: TextStyle(
            decoration: TextDecoration.none,
            fontFamily: 'TitilliumWeb',
            fontSize: 50,
          ),
        ),
        Text(
          "Hello World!",
          style: TextStyle(
            decoration: TextDecoration.none,
            fontFamily: 'TitilliumWeb',
            fontSize: 50,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          "Hello World!",
          style: TextStyle(
            decoration: TextDecoration.none,
            fontFamily: 'Anton',
            fontSize: 50,
            fontWeight: FontWeight.w400,
          ),
        ),
      ]),
    );
  }
}
