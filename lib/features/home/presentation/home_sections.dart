import 'package:equatable/equatable.dart';

import '../../folders/domain/entities/folder.dart';
import '../../folders/domain/entities/folder_tree.dart';
import '../../notes/domain/entities/note.dart';
import '../../notes/domain/entities/note_sort.dart';
import '../../../l10n/l10n.dart';

/// Everything the home tab renders, derived from the notes, folders and
/// settings state. Pure, so it is computed once per state change and is
/// easy to unit-test.
class HomeSections extends Equatable {
  const HomeSections({
    required this.pinned,
    required this.others,
    required this.topFolders,
    required this.activeFolderId,
    required this.lockedFolderIds,
    required this.totalNotes,
    required this.dueToday,
  });

  factory HomeSections.from({
    required List<Note> notes,
    required List<Folder> folders,
    required String? folderFilter,
    required NoteSort sort,
    DateTime? now,
  }) {
    final today = now ?? DateTime.now();
    // A filter pointing at a deleted folder falls back to "All".
    final activeId = folders.byId(folderFilter)?.id;
    final visible = activeId == null ? notes : notes.where((n) => n.folderId == activeId);

    bool isDueToday(Note n) {
      final r = n.reminderAt;
      return r != null &&
          r.isAfter(today) &&
          r.year == today.year &&
          r.month == today.month &&
          r.day == today.day;
    }

    return HomeSections(
      pinned: sort.apply(visible.where((n) => n.isPinned)),
      others: sort.apply(visible.where((n) => !n.isPinned)),
      topFolders: folders.childrenOf(null),
      activeFolderId: activeId,
      lockedFolderIds: folders.lockedIds(),
      totalNotes: notes.length,
      dueToday: notes.where(isDueToday).length,
    );
  }

  final List<Note> pinned;
  final List<Note> others;
  final List<Folder> topFolders;
  final String? activeFolderId;
  final Set<String> lockedFolderIds;
  final int totalNotes;
  final int dueToday;

  bool get isEmpty => pinned.isEmpty && others.isEmpty;

  String summary(AppLocalizations l) => [
        l.noteCount(totalNotes),
        if (dueToday > 0) l.dueToday(dueToday),
      ].join(' · ');

  @override
  List<Object?> get props =>
      [pinned, others, topFolders, activeFolderId, lockedFolderIds, totalNotes, dueToday];
}
