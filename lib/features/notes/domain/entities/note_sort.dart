import 'note.dart';

enum NoteSort {
  updated('Last edited'),
  created('Date created'),
  title('Title A–Z'),
  color('Colour');

  const NoteSort(this.label);
  final String label;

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
