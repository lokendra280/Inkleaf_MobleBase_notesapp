import 'package:equatable/equatable.dart';

import '../../folders/domain/entities/folder.dart';
import '../../folders/domain/entities/folder_tree.dart';
import '../../notes/domain/entities/checklist_item.dart';
import '../../notes/domain/entities/note.dart';
import '../../notes/domain/entities/note_sort.dart';
import '../../tasks/presentation/task_groups.dart';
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
    this.tasks = const [],
    this.tasksDone = 0,
    this.tasksTotal = 0,
    this.upNext,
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

    // The dashboard (to-dos, up next) never shows what sits behind a lock.
    final lockedIds = folders.lockedIds();
    final open = unlockedNotes(notes, folders)
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

    final items = [
      for (final n in open)
        if (n.type == NoteType.checklist)
          for (final i in n.checklist)
            if (i.text.trim().isNotEmpty) (n, i),
    ];
    // Open items first, newest note first; finished ones fill any spare rows.
    final shown = [
      ...items.where((e) => !e.$2.done),
      ...items.where((e) => e.$2.done),
    ].take(maxTasks).toList();

    final upcoming = open.where((n) => n.reminderAt != null && n.reminderAt!.isAfter(today)).toList()
      ..sort((a, b) => a.reminderAt!.compareTo(b.reminderAt!));

    return HomeSections(
      pinned: sort.apply(visible.where((n) => n.isPinned)),
      others: sort.apply(visible.where((n) => !n.isPinned)),
      topFolders: folders.childrenOf(null),
      activeFolderId: activeId,
      lockedFolderIds: lockedIds,
      totalNotes: notes.length,
      dueToday: notes.where(isDueToday).length,
      tasks: shown,
      tasksDone: items.where((e) => e.$2.done).length,
      tasksTotal: items.length,
      upNext: upcoming.firstOrNull,
    );
  }

  /// Rows in the home "to-dos" card.
  static const maxTasks = 3;

  final List<Note> pinned;
  final List<Note> others;
  final List<Folder> topFolders;
  final String? activeFolderId;
  final Set<String> lockedFolderIds;
  final int totalNotes;
  final int dueToday;

  /// Checklist items for the to-dos card, each with the note it belongs to.
  final List<(Note, ChecklistItem)> tasks;
  final int tasksDone;
  final int tasksTotal;

  /// The unlocked note with the soonest reminder still ahead.
  final Note? upNext;

  bool get isEmpty => pinned.isEmpty && others.isEmpty;

  String summary(AppLocalizations l) => [
        l.noteCount(totalNotes),
        if (dueToday > 0) l.dueToday(dueToday),
      ].join(' · ');

  @override
  List<Object?> get props =>
      [
        pinned,
        others,
        topFolders,
        activeFolderId,
        lockedFolderIds,
        totalNotes,
        dueToday,
        tasks,
        tasksDone,
        tasksTotal,
        upNext,
      ];
}
