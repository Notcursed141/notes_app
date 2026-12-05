import 'package:flutter_test/flutter_test.dart';
import 'package:notes_app/cubit/notes_cubit.dart';

void main() {
  group('NotesCubit', () {
    late NotesCubit cubit;

    setUp(() => cubit = NotesCubit());
    tearDown(() => cubit.close());

    test('starts empty', () {
      expect(cubit.state.notes, isEmpty);
    });

    test('adds trimmed note', () {
      cubit.addNote('  Первая заметка  ');
      expect(cubit.state.notes.single.text, 'Первая заметка');
    });

    test('ignores empty note', () {
      cubit.addNote('   ');
      expect(cubit.state.notes, isEmpty);
    });

    test('updates note', () {
      cubit.addNote('Старый текст');
      final id = cubit.state.notes.single.id;
      cubit.updateNote(id, 'Новый текст');
      expect(cubit.state.notes.single.text, 'Новый текст');
    });

    test('deletes note', () {
      cubit.addNote('Первая');
      cubit.addNote('Вторая');
      final id = cubit.state.notes.first.id;
      cubit.deleteNote(id);
      expect(cubit.state.notes.length, 1);
      expect(cubit.state.notes.single.text, 'Первая');
    });

    test('marks and unmarks important', () {
      cubit.addNote('Важная');
      final id = cubit.state.notes.single.id;
      cubit.setImportant(id, true);
      expect(cubit.state.notes.single.isImportant, true);
      cubit.setImportant(id, false);
      expect(cubit.state.notes.single.isImportant, false);
    });
  });
}
