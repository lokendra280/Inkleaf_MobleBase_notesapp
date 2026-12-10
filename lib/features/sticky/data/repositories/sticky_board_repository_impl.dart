import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/sticky_placement.dart';
import '../../domain/repositories/sticky_board_repository.dart';

/// Board layout is small view data, so it lives in shared preferences as JSON
/// rather than in the notes database.
class StickyBoardRepositoryImpl implements StickyBoardRepository {
  StickyBoardRepositoryImpl(this._prefs);

  final SharedPreferences _prefs;

  static const _key = 'sticky_board_v1';

  @override
  List<StickyPlacement> load() {
    final raw = _prefs.getString(_key);
    if (raw == null) return const [];
    try {
      final list = jsonDecode(raw);
      if (list is! List) return const [];
      return list.map(StickyPlacement.fromJson).whereType<StickyPlacement>().toList();
    } on FormatException {
      return const [];
    }
  }

  @override
  Future<void> save(List<StickyPlacement> placements) =>
      _prefs.setString(_key, jsonEncode([for (final p in placements) p.toJson()]));
}
