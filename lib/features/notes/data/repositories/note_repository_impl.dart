import '../../../../core/services/file_storage.dart';
import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';
import '../datasources/note_local_data_source.dart';

class NoteRepositoryImpl implements NoteRepository {
  NoteRepositoryImpl(this._local, this._files);

  final NoteLocalDataSource _local;
  final FileStorage _files;

  @override
  Future<List<Note>> getNotes() => _local.getAll(deleted: false);

  @override
  Future<List<Note>> getTrashedNotes() => _local.getTrashed();

  @override
  Future<Note?> getNote(String id) => _local.getById(id);

  @override
  Future<void> saveNote(Note note) => _local.upsert(note);

  @override
  Future<void> setDeleted(String id, {required bool deleted}) =>
      _local.setDeleted(id, deleted: deleted);

  @override
  Future<void> deleteForever(String id) async {
    final note = await _local.getById(id);
    if (note != null) await _deleteFiles(note);
    await _local.delete(id);
  }

  @override
  Future<void> emptyTrash() async {
    final trashed = await _local.getTrashed();
    for (final note in trashed) {
      await _deleteFiles(note);
    }
    await _local.deleteAllTrashed();
  }

  @override
  Future<List<Note>> search(String query) => _local.search(query);

  Future<void> _deleteFiles(Note note) async {
    for (final a in note.attachments) {
      await _files.delete(a.path);
    }
  }
}
