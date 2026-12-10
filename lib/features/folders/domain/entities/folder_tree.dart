import 'folder.dart';

/// Pure helpers for working with the nested folder hierarchy.
extension FolderTree on List<Folder> {
  List<Folder> childrenOf(String? parentId) =>
      where((f) => f.parentId == parentId).toList()
        ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

  Folder? byId(String? id) {
    if (id == null) return null;
    for (final f in this) {
      if (f.id == id) return f;
    }
    return null;
  }

  /// Depth-first list with indentation depth, for pickers.
  List<(Folder, int)> flattened() {
    final out = <(Folder, int)>[];
    void walk(String? parent, int depth) {
      for (final f in childrenOf(parent)) {
        out.add((f, depth));
        walk(f.id, depth + 1);
      }
    }

    walk(null, 0);
    return out;
  }

  Set<String> descendantsOf(String id) {
    final result = <String>{};
    void walk(String parent) {
      for (final f in childrenOf(parent)) {
        if (result.add(f.id)) walk(f.id);
      }
    }

    walk(id);
    return result;
  }

  /// Every folder that is locked, or sits inside a locked folder.
  Set<String> lockedIds() {
    final result = <String>{};
    for (final f in where((f) => f.isLocked)) {
      result
        ..add(f.id)
        ..addAll(descendantsOf(f.id));
    }
    return result;
  }

  /// "Work / Projects / Q4"
  String pathOf(String id) {
    final parts = <String>[];
    var current = byId(id);
    var guard = 0;
    while (current != null && guard++ < 32) {
      parts.insert(0, current.name);
      current = byId(current.parentId);
    }
    return parts.join(' / ');
  }
}
