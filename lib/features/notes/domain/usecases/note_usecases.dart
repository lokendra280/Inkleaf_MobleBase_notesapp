import '../../../../core/utils/result.dart';
import '../entities/note.dart';
import '../repositories/note_repository.dart';
import '../services/reminder_scheduler.dart';

class GetNotes {
  const GetNotes(this._repo);
  final NoteRepository _repo;

  Future<Result<List<Note>>> call() => guard(_repo.getNotes);
}

class GetTrashedNotes {
  const GetTrashedNotes(this._repo);
  final NoteRepository _repo;

  Future<Result<List<Note>>> call() => guard(_repo.getTrashedNotes);
}

/// Persists a note, stamps `updatedAt`, and keeps its reminder in sync.
class SaveNote {
  const SaveNote(this._repo, this._reminders);
  final NoteRepository _repo;
  final ReminderScheduler _reminders;

  Future<Result<Note>> call(Note note) => guard(() async {
        final saved = note.copyWith(updatedAt: DateTime.now());
        await _repo.saveNote(saved);
        await _syncReminder(saved);
        return saved;
      });

  Future<void> _syncReminder(Note note) async {
    try {
      if (note.hasActiveReminder && !note.isDeleted) {
        await _reminders.schedule(
          noteId: note.id,
          title: note.title.trim().isEmpty ? 'Inkleaf reminder' : note.title.trim(),
          body: note.isLocked ? 'You have a locked note waiting.' : _excerpt(note.previewText),
          at: note.reminderAt!,
        );
      } else {
        await _reminders.cancel(note.id);
      }
    } catch (_) {
      // A missing notification permission must never block saving.
    }
  }

  String _excerpt(String text) {
    final t = text.trim().replaceAll('\n', ' ');
    if (t.isEmpty) return 'Tap to open your note';
    return t.length > 120 ? '${t.substring(0, 117)}…' : t;
  }
}

class MoveNoteToTrash {
  const MoveNoteToTrash(this._repo, this._reminders);
  final NoteRepository _repo;
  final ReminderScheduler _reminders;

  Future<Result<void>> call(String id) => guard(() async {
        await _repo.setDeleted(id, deleted: true);
        try {
          await _reminders.cancel(id);
        } catch (_) {}
      });
}

class RestoreNote {
  const RestoreNote(this._repo);
  final NoteRepository _repo;

  Future<Result<void>> call(String id) => guard(() => _repo.setDeleted(id, deleted: false));
}

class DeleteNoteForever {
  const DeleteNoteForever(this._repo);
  final NoteRepository _repo;

  Future<Result<void>> call(String id) => guard(() => _repo.deleteForever(id));
}

class EmptyTrash {
  const EmptyTrash(this._repo);
  final NoteRepository _repo;

  Future<Result<void>> call() => guard(_repo.emptyTrash);
}

class SearchNotes {
  const SearchNotes(this._repo);
  final NoteRepository _repo;

  Future<Result<List<Note>>> call(String query) {
    final q = query.trim();
    if (q.isEmpty) return Future.value(const Ok(<Note>[]));
    return guard(() => _repo.search(q));
  }
}
