import 'package:equatable/equatable.dart';

import '../../folders/domain/entities/folder.dart';
import '../../folders/domain/entities/folder_tree.dart';
import '../../notes/domain/entities/checklist_item.dart';
import '../../notes/domain/entities/note.dart';

/// Notes that may appear outside their own page (Today, Tasks): never a
/// locked note, nor one in a locked folder or below one.
List<Note> unlockedNotes(List<Note> notes, List<Folder> folders) {
  final lockedIds = folders.lockedIds();
  return notes.where((n) => !n.isLocked && (n.folderId == null || !lockedIds.contains(n.folderId))).toList();
}

/// One checklist item, shown as a task. Its due time is its note's reminder.
class TaskEntry extends Equatable {
  const TaskEntry(this.note, this.item);

  final Note note;
  final ChecklistItem item;

  DateTime? get due => note.reminderAt;

  @override
  List<Object?> get props => [note, item];
}

enum TaskFilter { all, today, upcoming, done }

enum TaskBucket { overdue, today, tomorrow, later, noDate, done }

/// The Tasks tab's groups for one filter. Pure, so it is easy to unit-test.
class TaskGroups {
  const TaskGroups._(this.groups);

  final List<(TaskBucket, List<TaskEntry>)> groups;

  bool get isEmpty => groups.isEmpty;

  factory TaskGroups.from({
    required List<Note> notes,
    required List<Folder> folders,
    required TaskFilter filter,
    DateTime? now,
  }) {
    final at = now ?? DateTime.now();
    final today = DateTime(at.year, at.month, at.day);

    final entries = [
      for (final n in unlockedNotes(notes, folders))
        if (n.type == NoteType.checklist)
          for (final i in n.checklist)
            if (i.text.trim().isNotEmpty) TaskEntry(n, i),
    ];

    TaskBucket bucketOf(TaskEntry e) {
      if (e.item.done) return TaskBucket.done;
      final due = e.due;
      if (due == null) return TaskBucket.noDate;
      if (due.isBefore(at)) return TaskBucket.overdue;
      final days = DateTime(due.year, due.month, due.day).difference(today).inDays;
      if (days == 0) return TaskBucket.today;
      if (days == 1) return TaskBucket.tomorrow;
      return TaskBucket.later;
    }

    final wanted = switch (filter) {
      TaskFilter.all => const [TaskBucket.overdue, TaskBucket.today, TaskBucket.tomorrow, TaskBucket.later, TaskBucket.noDate],
      TaskFilter.today => const [TaskBucket.overdue, TaskBucket.today],
      TaskFilter.upcoming => const [TaskBucket.tomorrow, TaskBucket.later],
      TaskFilter.done => const [TaskBucket.done],
    };

    // Soonest first; undated and finished ones by most recently edited note.
    // A stable sort keeps each note's items in their own order.
    int byDue(TaskEntry a, TaskEntry b) {
      final da = a.due, db = b.due;
      if (da != null && db != null && da != db && a.note.id != b.note.id) return da.compareTo(db);
      return b.note.updatedAt.compareTo(a.note.updatedAt);
    }

    int byRecent(TaskEntry a, TaskEntry b) => b.note.updatedAt.compareTo(a.note.updatedAt);

    final groups = <(TaskBucket, List<TaskEntry>)>[];
    for (final bucket in wanted) {
      final items = entries.where((e) => bucketOf(e) == bucket).toList();
      if (items.isEmpty) continue;
      final int Function(TaskEntry, TaskEntry) order =
          bucket == TaskBucket.done || bucket == TaskBucket.noDate ? byRecent : byDue;
      mergeSort(items, compare: order);
      groups.add((bucket, items));
    }
    return TaskGroups._(groups);
  }
}

/// Stable in-place merge sort ([List.sort] is not stable).
void mergeSort<T>(List<T> list, {required int Function(T, T) compare}) {
  if (list.length < 2) return;
  final mid = list.length ~/ 2;
  final left = list.sublist(0, mid);
  final right = list.sublist(mid);
  mergeSort(left, compare: compare);
  mergeSort(right, compare: compare);
  var i = 0, j = 0, k = 0;
  while (i < left.length && j < right.length) {
    list[k++] = compare(right[j], left[i]) < 0 ? right[j++] : left[i++];
  }
  while (i < left.length) {
    list[k++] = left[i++];
  }
  while (j < right.length) {
    list[k++] = right[j++];
  }
}
