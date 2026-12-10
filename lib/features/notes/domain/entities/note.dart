import 'package:equatable/equatable.dart';

import 'attachment.dart';
import 'checklist_item.dart';

enum NoteType { text, checklist }

class Note extends Equatable {
  const Note({
    required this.id,
    this.title = '',
    this.content = '',
    this.plainText = '',
    this.type = NoteType.text,
    this.checklist = const [],
    this.colorIndex = 0,
    this.folderId,
    this.isPinned = false,
    this.isLocked = false,
    this.isDeleted = false,
    this.reminderAt,
    this.attachments = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  factory Note.create({
    required String id,
    NoteType type = NoteType.text,
    String? folderId,
    DateTime? reminderAt,
    int colorIndex = 0,
  }) {
    final now = DateTime.now();
    return Note(
      id: id,
      type: type,
      folderId: folderId,
      reminderAt: reminderAt,
      colorIndex: colorIndex,
      createdAt: now,
      updatedAt: now,
    );
  }

  final String id;
  final String title;

  /// Rich text body, stored as a Quill Delta JSON string.
  final String content;

  /// Plain-text mirror of the body, used for previews and search.
  final String plainText;
  final NoteType type;
  final List<ChecklistItem> checklist;
  final int colorIndex;
  final String? folderId;
  final bool isPinned;
  final bool isLocked;
  final bool isDeleted;
  final DateTime? reminderAt;
  final List<Attachment> attachments;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isBlank =>
      title.trim().isEmpty &&
      plainText.trim().isEmpty &&
      checklist.every((i) => i.text.trim().isEmpty) &&
      attachments.isEmpty;

  bool get hasActiveReminder =>
      reminderAt != null && reminderAt!.isAfter(DateTime.now());

  List<Attachment> get visualAttachments =>
      attachments.where((a) => a.isVisual).toList();

  String get previewText => type == NoteType.checklist
      ? checklist.map((i) => i.text).where((t) => t.trim().isNotEmpty).join('\n')
      : plainText;

  /// Nullable fields take a closure so they can be explicitly cleared:
  /// `note.copyWith(folderId: () => null)`.
  Note copyWith({
    String? title,
    String? content,
    String? plainText,
    NoteType? type,
    List<ChecklistItem>? checklist,
    int? colorIndex,
    String? Function()? folderId,
    bool? isPinned,
    bool? isLocked,
    bool? isDeleted,
    DateTime? Function()? reminderAt,
    List<Attachment>? attachments,
    DateTime? updatedAt,
  }) {
    return Note(
      id: id,
      title: title ?? this.title,
      content: content ?? this.content,
      plainText: plainText ?? this.plainText,
      type: type ?? this.type,
      checklist: checklist ?? this.checklist,
      colorIndex: colorIndex ?? this.colorIndex,
      folderId: folderId != null ? folderId() : this.folderId,
      isPinned: isPinned ?? this.isPinned,
      isLocked: isLocked ?? this.isLocked,
      isDeleted: isDeleted ?? this.isDeleted,
      reminderAt: reminderAt != null ? reminderAt() : this.reminderAt,
      attachments: attachments ?? this.attachments,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        content,
        plainText,
        type,
        checklist,
        colorIndex,
        folderId,
        isPinned,
        isLocked,
        isDeleted,
        reminderAt,
        attachments,
        createdAt,
        updatedAt,
      ];
}
