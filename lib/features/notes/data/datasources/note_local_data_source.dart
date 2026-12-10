import 'package:sqflite/sqflite.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/note.dart';
import '../models/note_model.dart';

abstract interface class NoteLocalDataSource {
  Future<List<Note>> getAll({required bool deleted});
  Future<Note?> getById(String id);
  Future<void> upsert(Note note);
  Future<void> setDeleted(String id, {required bool deleted});
  Future<void> delete(String id);
  Future<List<Note>> getTrashed();
  Future<void> deleteAllTrashed();
  Future<List<Note>> search(String query);
}

class NoteLocalDataSourceImpl implements NoteLocalDataSource {
  NoteLocalDataSourceImpl(this._db);

  final AppDatabase _db;
  static const _table = 'notes';

  @override
  Future<List<Note>> getAll({required bool deleted}) async {
    final db = await _db.database;
    final rows = await db.query(
      _table,
      where: 'is_deleted = ?',
      whereArgs: [deleted ? 1 : 0],
      orderBy: 'updated_at DESC',
    );
    return rows.map(NoteModel.fromMap).toList();
  }

  @override
  Future<Note?> getById(String id) async {
    final db = await _db.database;
    final rows = await db.query(_table, where: 'id = ?', whereArgs: [id], limit: 1);
    return rows.isEmpty ? null : NoteModel.fromMap(rows.first);
  }

  @override
  Future<void> upsert(Note note) async {
    final db = await _db.database;
    await db.insert(_table, NoteModel.toMap(note),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  @override
  Future<void> setDeleted(String id, {required bool deleted}) async {
    final db = await _db.database;
    await db.update(
      _table,
      {'is_deleted': deleted ? 1 : 0, 'updated_at': DateTime.now().millisecondsSinceEpoch},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<void> delete(String id) async {
    final db = await _db.database;
    await db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<List<Note>> getTrashed() => getAll(deleted: true);

  @override
  Future<void> deleteAllTrashed() async {
    final db = await _db.database;
    await db.delete(_table, where: 'is_deleted = 1');
  }

  @override
  Future<List<Note>> search(String query) async {
    final db = await _db.database;
    final like = '%$query%';
    // Locked notes only match on their title, never their body.
    final rows = await db.query(
      _table,
      where: 'is_deleted = 0 AND (title LIKE ? OR (is_locked = 0 AND plain_text LIKE ?))',
      whereArgs: [like, like],
      orderBy: 'updated_at DESC',
    );
    return rows.map(NoteModel.fromMap).toList();
  }
}
