import '../models/note.dart';

class NotesState {
  const NotesState({this.notes = const []});

  final List<Note> notes;
}
