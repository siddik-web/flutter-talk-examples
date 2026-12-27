# SQLite CRUD notes app (fluttertalk.com post 324)

Verified on Flutter 3.38.7 with sqflite 2.4.2 and path_provider: `flutter analyze` is clean, the unit test passes, and the app runs on the Android emulator. Create, read, update and delete all work, with no exceptions.

Changes from the post:
- The post's `DBHelper` block was flattened onto one line and was incomplete (no insert, read, update or delete). This project has all four methods in `lib/db_helper.dart`.
- The post's `static Future get database async` is invalid Dart. It is written as `static Future<Database> get database async` here.
