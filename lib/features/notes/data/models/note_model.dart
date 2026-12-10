import 'dart:convert';

import '../../domain/entities/attachment.dart';
import '../../domain/entities/checklist_item.dart';
import '../../domain/entities/note.dart';

/// Maps [Note] to and from a SQLite row. The same map shape is used
/// for JSON backups, so keep every value JSON-encodable.
abstract final class NoteModel {
  static Map<String, Object?> toMap(Note n) => {
        'id': n.id,
        'title': n.title,
        'content': n.content,
        'plain_text': n.plainText,
        'type': n.type.name,
        'checklist': jsonEncode(n.checklist.map(_itemToJson).toList()),
        'color_index': n.colorIndex,
        'folder_id': n.folderId,
        'is_pinned': n.isPinned ? 1 : 0,
        'is_locked': n.isLocked ? 1 : 0,
        'is_deleted': n.isDeleted ? 1 : 0,
        'reminder_at': n.reminderAt?.millisecondsSinceEpoch,
        'attachments': jsonEncode(n.attachments.map(_attachmentToJson).toList()),
        'created_at': n.createdAt.millisecondsSinceEpoch,
        'updated_at': n.updatedAt.millisecondsSinceEpoch,
      };

  static Note fromMap(Map<String, Object?> m) => Note(
        id: m['id'] as String,
        title: (m['title'] as String?) ?? '',
        content: (m['content'] as String?) ?? '',
        plainText: (m['plain_text'] as String?) ?? '',
        type: NoteType.values.firstWhere(
          (t) => t.name == m['type'],
          orElse: () => NoteType.text,
        ),
        checklist: _decodeList(m['checklist'], _itemFromJson),
        colorIndex: _int(m['color_index']),
        folderId: m['folder_id'] as String?,
        isPinned: _int(m['is_pinned']) == 1,
        isLocked: _int(m['is_locked']) == 1,
        isDeleted: _int(m['is_deleted']) == 1,
        reminderAt: m['reminder_at'] == null ? null : _date(m['reminder_at']),
        attachments: _decodeList(m['attachments'], _attachmentFromJson),
        createdAt: _date(m['created_at']),
        updatedAt: _date(m['updated_at']),
      );

  static int _int(Object? v) => (v as num?)?.toInt() ?? 0;

  static DateTime _date(Object? v) => DateTime.fromMillisecondsSinceEpoch(_int(v));

  static List<T> _decodeList<T>(Object? raw, T Function(Map<String, dynamic>) parse) {
    if (raw is! String || raw.isEmpty) return const [];
    final decoded = jsonDecode(raw);
    if (decoded is! List) return const [];
    return decoded.whereType<Map<String, dynamic>>().map(parse).toList();
  }

  static Map<String, Object?> _itemToJson(ChecklistItem i) =>
      {'id': i.id, 'text': i.text, 'done': i.done};

  static ChecklistItem _itemFromJson(Map<String, dynamic> j) => ChecklistItem(
        id: j['id'] as String,
        text: (j['text'] as String?) ?? '',
        done: (j['done'] as bool?) ?? false,
      );

  static Map<String, Object?> _attachmentToJson(Attachment a) =>
      {'id': a.id, 'path': a.path, 'kind': a.kind.name, 'name': a.name};

  static Attachment _attachmentFromJson(Map<String, dynamic> j) => Attachment(
        id: j['id'] as String,
        path: j['path'] as String,
        name: (j['name'] as String?) ?? '',
        kind: AttachmentKind.values.firstWhere(
          (k) => k.name == j['kind'],
          orElse: () => AttachmentKind.file,
        ),
      );
}
