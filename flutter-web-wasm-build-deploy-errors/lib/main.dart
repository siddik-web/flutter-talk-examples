import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

const isRunningWithWasm = bool.fromEnvironment('dart.tool.dart2wasm');

void notify(String message) {
  web.window.alert(message);
}

void main() => runApp(const MaterialApp(
      home: Scaffold(body: Center(child: Text('Wasm check'))),
    ));
