import 'dart:convert';
import 'dart:io';

import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/repositories/backup_repository.dart';

class BackupRepositoryImpl implements BackupRepository {
  BackupRepositoryImpl(this._db);

  final AppDatabase _db;
  static const _marker = 'inkleaf-backup';
  static const _version = 1;

  @override
  Future<String> exportBackup() async {
    final db = await _db.database;
    final payload = {
      'format': _marker,
      'version': _version,
      'exportedAt': DateTime.now().toIso8601String(),
      'folders': await db.query('folders'),
      'notes': await db.query('notes'),
    };
    final dir = await getTemporaryDirectory();
    final stamp = DateFormat('yyyyMMdd_HHmm').format(DateTime.now());
    final file = File(p.join(dir.path, 'inkleaf_backup_$stamp.json'));
    await file.writeAsString(jsonEncode(payload), flush: true);
    return file.path;
  }

  @override
  Future<int> importBackup(String path) async {
    final raw = jsonDecode(await File(path).readAsString());
    if (raw is! Map<String, dynamic> || raw['format'] != _marker) {
      throw const FormatException('This file is not an Inkleaf backup.');
    }
    final folders = (raw['folders'] as List? ?? const []).whereType<Map<String, dynamic>>();
    final notes = (raw['notes'] as List? ?? const []).whereType<Map<String, dynamic>>();

    final db = await _db.database;
    await db.transaction((txn) async {
      final batch = txn.batch();
      for (final f in folders) {
        batch.insert('folders', f, conflictAlgorithm: ConflictAlgorithm.replace);
      }
      for (final n in notes) {
        batch.insert('notes', n, conflictAlgorithm: ConflictAlgorithm.replace);
      }
      await batch.commit(noResult: true);
    });
    return notes.length;
  }
}
