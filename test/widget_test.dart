import 'package:flutter_test/flutter_test.dart';
import 'package:inkleaf/core/utils/result.dart';
import 'package:inkleaf/features/folders/domain/entities/folder.dart';
import 'package:inkleaf/features/folders/domain/entities/folder_tree.dart';
import 'package:inkleaf/features/notes/data/models/note_model.dart';
import 'package:inkleaf/features/notes/domain/entities/attachment.dart';
import 'package:inkleaf/features/notes/domain/entities/checklist_item.dart';
import 'package:inkleaf/features/notes/domain/entities/note.dart';
import 'package:inkleaf/features/notes/domain/entities/note_sort.dart';
import 'package:inkleaf/features/notes/domain/repositories/note_repository.dart';
import 'package:inkleaf/features/notes/domain/services/reminder_scheduler.dart';
import 'package:inkleaf/features/notes/domain/usecases/note_usecases.dart';

class _MemoryNotes implements NoteRepository {
  final store = <String, Note>{};

  @override
  Future<List<Note>> getNotes() async => store.values.where((n) => !n.isDeleted).toList();
  @override
  Future<List<Note>> getTrashedNotes() async => store.values.where((n) => n.isDeleted).toList();
  @override
  Future<Note?> getNote(String id) async => store[id];
  @override
  Future<void> saveNote(Note note) async => store[note.id] = note;
  @override
  Future<void> setDeleted(String id, {required bool deleted}) async =>
      store[id] = store[id]!.copyWith(isDeleted: deleted);
  @override
  Future<void> deleteForever(String id) async => store.remove(id);
  @override
  Future<void> emptyTrash() async => store.removeWhere((_, n) => n.isDeleted);
  @override
  Future<List<Note>> search(String q) async =>
      store.values.where((n) => n.title.contains(q) || (!n.isLocked && n.plainText.contains(q))).toList();
}

class _FakeReminders implements ReminderScheduler {
  final scheduled = <String>{};

  @override
  Future<void> schedule({required String noteId, required String title, required String body, required DateTime at, bool isLocked = false}) async =>
      scheduled.add(noteId);
  @override
  Future<void> cancel(String noteId) async => scheduled.remove(noteId);
}

Note _checklistNote({DateTime? reminder}) => Note(
      id: 'a',
      title: 'Groceries',
      type: NoteType.checklist,
      checklist: const [
        ChecklistItem(id: '1', text: 'Milk', done: true),
        ChecklistItem(id: '2', text: 'Eggs'),
      ],
      folderId: 'f1',
      colorIndex: 3,
      reminderAt: reminder,
      attachments: const [Attachment(id: 'x', path: '/p.png', kind: AttachmentKind.drawing, name: 'Sketch')],
      createdAt: DateTime.fromMillisecondsSinceEpoch(1000),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(2000),
    );

void main() {
  group('Note entity & model', () {
    test('round-trips through the database map', () {
      final note = _checklistNote(reminder: DateTime.fromMillisecondsSinceEpoch(5000));
      expect(NoteModel.fromMap(NoteModel.toMap(note)), note);
    });

    test('checklist preview text and blank detection', () {
      expect(_checklistNote().previewText, 'Milk\nEggs');
      expect(Note.create(id: 'b').isBlank, isTrue);
    });

    test('copyWith can clear nullable fields', () {
      expect(_checklistNote().copyWith(folderId: () => null).folderId, isNull);
    });
  });

  group('NoteSort', () {
    final a = Note.create(id: '1').copyWith(title: 'beta', colorIndex: 2);
    final b = Note.create(id: '2').copyWith(title: 'Alpha', colorIndex: 1);

    test('title sorts A–Z ignoring case', () => expect(NoteSort.title.apply([a, b]).first.id, '2'));
    test('colour sorts by palette order', () => expect(NoteSort.color.apply([a, b]).first.id, '2'));
  });

  group('Folder tree', () {
    final now = DateTime.now();
    final tree = [
      Folder(id: 'f1', name: 'Work', isLocked: true, createdAt: now),
      Folder(id: 'f2', name: 'Q4', parentId: 'f1', createdAt: now),
      Folder(id: 'f3', name: 'Ideas', parentId: 'f2', createdAt: now),
      Folder(id: 'f4', name: 'Home', createdAt: now),
    ];

    test('locking a folder locks everything inside it', () {
      expect(tree.lockedIds(), {'f1', 'f2', 'f3'});
    });

    test('path and flattened order', () {
      expect(tree.pathOf('f3'), 'Work / Q4 / Ideas');
      expect(tree.flattened().map((e) => '${e.$1.name}:${e.$2}'), ['Home:0', 'Work:0', 'Q4:1', 'Ideas:2']);
    });
  });

  group('Use cases', () {
    late _MemoryNotes repo;
    late _FakeReminders reminders;

    setUp(() {
      repo = _MemoryNotes();
      reminders = _FakeReminders();
    });

    test('SaveNote schedules and cancels reminders', () async {
      final save = SaveNote(repo, reminders);
      final result = await save(_checklistNote(reminder: DateTime.now().add(const Duration(hours: 1))));
      expect(result, isA<Ok<Note>>());
      expect(reminders.scheduled, contains('a'));

      await save(_checklistNote());
      expect(reminders.scheduled, isEmpty);
    });

    test('trash, restore and search', () async {
      await SaveNote(repo, reminders)(_checklistNote());
      await MoveNoteToTrash(repo, reminders)('a');
      expect((await GetNotes(repo)()).valueOrNull, isEmpty);

      await RestoreNote(repo)('a');
      expect((await SearchNotes(repo)('Groc')).valueOrNull, hasLength(1));
      expect((await SearchNotes(repo)('   ')).valueOrNull, isEmpty);
    });
  });
}
