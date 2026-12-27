import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_crud_app/note.dart';

void main() {
  test('note maps to and from a database row', () {
    final note = Note(id: 1, title: 'Milk', content: '2 litres');
    final back = Note.fromMap(note.toMap());
    expect(back.id, 1);
    expect(back.title, 'Milk');
    expect(back.content, '2 litres');
  });
}
