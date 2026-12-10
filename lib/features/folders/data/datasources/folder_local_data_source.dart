import 'package:sqflite/sqflite.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/folder.dart';
import '../models/folder_model.dart';

abstract interface class FolderLocalDataSource {
  Future<List<Folder>> getAll();
  Future<void> upsert(Folder folder);
  Future<void> delete(String id);
}

class FolderLocalDataSourceImpl implements FolderLocalDataSource {
  FolderLocalDataSourceImpl(this._db);

  final AppDatabase _db;

  @override
  Future<List<Folder>> getAll() async {
    final db = await _db.database;
    final rows = await db.query('folders', orderBy: 'name COLLATE NOCASE');
    return rows.map(FolderModel.fromMap).toList();
  }

  @override
  Future<void> upsert(Folder folder) async {
    final db = await _db.database;
    await db.insert('folders', FolderModel.toMap(folder),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  @override
  Future<void> delete(String id) async {
    final db = await _db.database;
    await db.transaction((txn) async {
      final rows = await txn.query('folders',
          columns: ['parent_id'], where: 'id = ?', whereArgs: [id], limit: 1);
      final parent = rows.isEmpty ? null : rows.first['parent_id'] as String?;
      await txn.update('folders', {'parent_id': parent},
          where: 'parent_id = ?', whereArgs: [id]);
      await txn.update('notes', {'folder_id': parent},
          where: 'folder_id = ?', whereArgs: [id]);
      await txn.delete('folders', where: 'id = ?', whereArgs: [id]);
    });
  }
}
