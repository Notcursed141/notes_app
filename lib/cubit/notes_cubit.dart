import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/note.dart';
import 'notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  NotesCubit() : super(const NotesState());

  int _nextId = 0;

  void addNote(String text) {
    final t = text.trim();
    if (t.isEmpty) return;
    final note = Note(id: (_nextId++).toString(), text: t);
    emit(NotesState(notes: [note, ...state.notes]));
  }

  void updateNote(String id, String text) {
    final t = text.trim();
    if (t.isEmpty) return;
    emit(NotesState(
      notes: [
        for (final n in state.notes)
          if (n.id == id) n.copyWith(text: t) else n,
      ],
    ));
  }

  void deleteNote(String id) {
    emit(NotesState(notes: state.notes.where((n) => n.id != id).toList()));
  }

  void setImportant(String id, bool value) {
    emit(NotesState(
      notes: [
        for (final n in state.notes)
          if (n.id == id) n.copyWith(isImportant: value) else n,
      ],
    ));
  }
}
