import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'note.dart';

class DBHelper {
  static Database? _database;
  static const String dbName = 'notes.db';
  static const String table = 'notes';
  static const int version = 1;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), dbName);
    return openDatabase(
      path,
      version: version,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $table (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            content TEXT
          )
        ''');
      },
    );
  }

  // Create
  static Future<int> insertNote(Note note) async {
    final db = await database;
    return db.insert(table, note.toMap());
  }

  // Read
  static Future<List<Note>> getNotes() async {
    final db = await database;
    final maps = await db.query(table, orderBy: 'id DESC');
    return maps.map(Note.fromMap).toList();
  }

  // Update
  static Future<int> updateNote(Note note) async {
    final db = await database;
    return db.update(table, note.toMap(), where: 'id = ?', whereArgs: [note.id]);
  }

  // Delete
  static Future<int> deleteNote(int id) async {
    final db = await database;
    return db.delete(table, where: 'id = ?', whereArgs: [id]);
  }
}
