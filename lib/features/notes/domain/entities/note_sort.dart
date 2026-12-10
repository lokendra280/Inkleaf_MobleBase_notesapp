import 'note.dart';

/// Display names live in `l10n.dart` (`sortLabel`).
enum NoteSort {
  updated,
  created,
  title,
  color;

  List<Note> apply(Iterable<Note> notes) {
    final list = notes.toList();
    list.sort((a, b) => switch (this) {
          NoteSort.updated => b.updatedAt.compareTo(a.updatedAt),
          NoteSort.created => b.createdAt.compareTo(a.createdAt),
          NoteSort.title => a.title.toLowerCase().compareTo(b.title.toLowerCase()),
          NoteSort.color => a.colorIndex != b.colorIndex
              ? a.colorIndex.compareTo(b.colorIndex)
              : b.updatedAt.compareTo(a.updatedAt),
        });
    return list;
  }
}
