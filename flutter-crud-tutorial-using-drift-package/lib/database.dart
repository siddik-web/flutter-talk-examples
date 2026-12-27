import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'database.g.dart';

class Category extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(max: 255)();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get color => integer()();
}

class Note extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(max: 255).nullable()();
  TextColumn get content => text().named('body')();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get colorIndex => integer()();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  IntColumn get categoryId => integer()
      .withDefault(const Constant(1))
      .references(Category, #id,
          onDelete: KeyAction.setDefault, onUpdate: KeyAction.cascade)();
}



@DriftDatabase(tables: [Category, Note])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'db'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await into(category).insert(CategoryCompanion.insert(
            title: 'General',
            createdAt: DateTime.now(),
            color: 0xFF2196F3,
          ));
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );


Future<int> addCategory(String title, int color) {
  return into(category).insert(CategoryCompanion.insert(
    title: title,
    createdAt: DateTime.now(),
    color: color,
  ));
}



Future<bool> updateCategory(CategoryData data) {
  return update(category).replace(data);
}



Future<int> deleteNote(int id) {
  return (delete(note)..where((tbl) => tbl.id.equals(id))).go();
}



Future<List<({NoteData note, CategoryData category})>> searchNotes(
    String keyword) async {
  final query = select(note).join([
    innerJoin(category, category.id.equalsExp(note.categoryId)),
  ])
    ..where(note.title.like('%$keyword%') | note.content.like('%$keyword%'));

  final rows = await query.get();

  return rows
      .map((row) => (
            note: row.readTable(note),
            category: row.readTable(category),
          ))
      .toList();
}



Stream<List<NoteData>> watchNotes() => select(note).watch();

// In a widget: create the stream once, for example in initState.
StreamBuilder<List<NoteData>>(
  stream: notesStream,
  builder: (context, snapshot) {
    final notes = snapshot.data ?? const <NoteData>[];
    return ListView.builder(
      itemCount: notes.length,
      itemBuilder: (context, i) => ListTile(title: Text(notes[i].content)),
    );
  },
)


}
