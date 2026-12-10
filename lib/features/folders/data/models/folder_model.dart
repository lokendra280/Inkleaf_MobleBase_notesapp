import '../../domain/entities/folder.dart';

abstract final class FolderModel {
  static Map<String, Object?> toMap(Folder f) => {
        'id': f.id,
        'name': f.name,
        'parent_id': f.parentId,
        'color_index': f.colorIndex,
        'is_locked': f.isLocked ? 1 : 0,
        'created_at': f.createdAt.millisecondsSinceEpoch,
      };

  static Folder fromMap(Map<String, Object?> m) => Folder(
        id: m['id'] as String,
        name: (m['name'] as String?) ?? 'Folder',
        parentId: m['parent_id'] as String?,
        colorIndex: (m['color_index'] as num?)?.toInt() ?? 0,
        isLocked: ((m['is_locked'] as num?)?.toInt() ?? 0) == 1,
        createdAt: DateTime.fromMillisecondsSinceEpoch((m['created_at'] as num?)?.toInt() ?? 0),
      );
}
