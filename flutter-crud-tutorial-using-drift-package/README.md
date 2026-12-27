# Drift CRUD tutorial (fluttertalk.com post 282): NOT VERIFIED

The post's dependencies (drift ^2.36.0, drift_flutter ^0.3.1, drift_dev ^2.36.0, build_runner ^2.17.2) need a newer Dart SDK than the one on the test machine (Dart 3.10.7, Flutter 3.38.7). `build_runner` fails with "dart compile does not support build hooks, use 'dart build'", so the generated `database.g.dart` cannot be produced here. Older Drift versions that do resolve are not compatible with `drift_flutter` 0.3.

`lib/database.dart` is the post's code assembled from its blocks (2, 3, 5 to 9). It has not been compiled or run. Blocks 10 and 11 (migration and test constructor) are not included.
