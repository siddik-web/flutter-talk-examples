# JSON encode and decode (fluttertalk.com post 362)

Each `bin/blockN.dart` is one code block from the post. Run any of them with `dart run bin/blockN.dart`.

Verified with the Dart SDK: all ten analyze clean after one fix, and blocks 1, 2, 5, 6, 7, 8, 9 and 10 run and print the expected output.

Fix made: block 10 used `DateTime.fromIso8601String`, which does not exist in Dart. The project uses `DateTime.parse`.

Blocks 3 and 4 are Flutter widget fragments. They compile when placed in a Flutter app with `import 'dart:convert';` and `import 'package:flutter/material.dart';`.
