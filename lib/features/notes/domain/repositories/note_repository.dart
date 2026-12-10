import '../entities/note.dart';

abstract interface class NoteRepository {
  Future<List<Note>> getNotes();
  Future<List<Note>> getTrashedNotes();
  Future<Note?> getNote(String id);
  Future<void> saveNote(Note note);
  Future<void> setDeleted(String id, {required bool deleted});
  Future<void> deleteForever(String id);
  Future<void> emptyTrash();
  Future<List<Note>> search(String query);
}
