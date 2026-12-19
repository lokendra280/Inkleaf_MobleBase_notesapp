import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/utils/date_format.dart';
import '../../../../core/widgets/common.dart';
import '../../../folders/domain/entities/folder.dart';
import '../../../folders/presentation/cubit/folders_cubit.dart';
import '../../../notes/presentation/cubit/notes_cubit.dart';
import '../../../notes/presentation/pages/note_editor_page.dart';
import '../../../focus/presentation/pages/focus_page.dart';
import '../../../search/presentation/pages/search_page.dart';
import '../task_groups.dart';
import '../widgets/task_widgets.dart';
import '../../../../l10n/l10n.dart';

/// The Tasks tab, after the design's Tasks screen: every checklist item,
/// grouped by when its note's reminder is due.
class TasksTab extends StatefulWidget {
  const TasksTab({super.key});

  @override
  State<TasksTab> createState() => _TasksTabState();
}

class _TasksTabState extends State<TasksTab> {
  // Which filter is showing is pure view state, so it stays local.
  TaskFilter _filter = TaskFilter.all;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final notes = context.select((NotesCubit c) => c.state.notes);
    final folders = context.select((FoldersCubit c) => c.state.folders);
    final groups = TaskGroups.from(notes: notes, folders: folders, filter: _filter);

    String label(TaskFilter f) => switch (f) {
          TaskFilter.all => l.all,
          TaskFilter.today => l.today,
          TaskFilter.upcoming => l.filterUpcoming,
          TaskFilter.done => l.filterDone,
        };

    return SafeArea(
      bottom: false,
      child: RefreshIndicator(
        onRefresh: context.read<NotesCubit>().load,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
          slivers: [
            SliverToBoxAdapter(
              child: ScreenHeader(
                title: l.tabTasks,
                actions: [
                  RoundIconButton(
                    icon: const AppIcon(AppIcons.search),
                    tooltip: l.search,
                    onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SearchPage())),
                  ),
                  const SizedBox(width: 8),
                  RoundIconButton(
                    icon: const Icon(Icons.timer_outlined),
                    tooltip: l.focusOpen,
                    onPressed: () => FocusPage.open(context),
                  ),
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 52,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
                  itemCount: TaskFilter.values.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final f = TaskFilter.values[i];
                    return InkPill(label: label(f), selected: f == _filter, onTap: () => setState(() => _filter = f));
                  },
                ),
              ),
            ),
            if (groups.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 150),
                  child: EmptyState(
                    icon: const Icon(Icons.task_alt_rounded),
                    title: l.tasksEmptyTitle,
                    message: l.tasksEmptyMessage,
                  ),
                ),
              )
            else ...[
              for (final (bucket, items) in groups.groups) ...[
                SliverToBoxAdapter(child: _GroupHeading(bucket: bucket, count: items.length)),
                SliverList.separated(
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (_, i) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: _TaskCard(entry: items[i], bucket: bucket, folders: folders),
                  ),
                ),
              ],
              // Room for the capture button and the nav bar.
              const SliverToBoxAdapter(child: SizedBox(height: 168)),
            ],
          ],
        ),
      ),
    );
  }
}

class _GroupHeading extends StatelessWidget {
  const _GroupHeading({required this.bucket, required this.count});

  final TaskBucket bucket;
  final int count;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    final name = switch (bucket) {
      TaskBucket.overdue => l.groupOverdue,
      TaskBucket.today => l.today,
      TaskBucket.tomorrow => l.groupTomorrow,
      TaskBucket.later => l.groupLater,
      TaskBucket.noDate => l.groupNoDate,
      TaskBucket.done => l.filterDone,
    };
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: [
          Semantics(
            header: true,
            child: Text(
              name.toUpperCase(),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
                color: bucket == TaskBucket.overdue ? ink.danger : ink.inkBody,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text('$count', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: ink.inkMuted)),
        ],
      ),
    );
  }
}

class _TaskCard extends StatelessWidget {
  const _TaskCard({required this.entry, required this.bucket, required this.folders});

  final TaskEntry entry;
  final TaskBucket bucket;
  final List<Folder> folders;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    final note = entry.note;
    final item = entry.item;
    final folder = folders.where((f) => f.id == note.folderId).firstOrNull;
    final noteTitle = note.title.trim();
    final due = entry.due;

    final (String?, ChipTone) chip = switch (bucket) {
      TaskBucket.done => (l.filterDone, ChipTone.done),
      TaskBucket.overdue => (friendlyDate(l, due!), ChipTone.urgent),
      TaskBucket.today => (DateFormat.jm(l.localeName).format(due!), ChipTone.urgent),
      TaskBucket.tomorrow => (DateFormat.jm(l.localeName).format(due!), ChipTone.soon),
      TaskBucket.later => (DateFormat.MMMd(l.localeName).format(due!), ChipTone.neutral),
      TaskBucket.noDate => (null, ChipTone.neutral),
    };
    final (dueLabel, tone) = chip;

    return InkSurface(
      radius: 18,
      onTap: () => NoteEditorPage.open(context, note: note),
      // Long-press starts a focus session on this task.
      onLongPress: item.done ? null : () => FocusPage.open(context, task: entry),
      padding: const EdgeInsets.fromLTRB(4, 4, 14, 4),
      child: Row(
        children: [
          TaskCheck(done: item.done, label: item.text, size: 28, onTap: () => toggleTask(context, note, item)),
          const SizedBox(width: 4),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.text.trim(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: item.done ? ink.inkMuted : ink.ink,
                      decoration: item.done ? TextDecoration.lineThrough : null,
                      decorationColor: ink.inkMuted,
                    ),
                  ),
                  if (folder != null || noteTitle.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        if (folder != null) ...[
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: AppPalette.folderColor(folder.colorIndex),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                          const SizedBox(width: 5),
                          Flexible(child: _meta(context, folder.name)),
                          if (noteTitle.isNotEmpty) const SizedBox(width: 10),
                        ],
                        if (noteTitle.isNotEmpty) Flexible(child: _meta(context, noteTitle)),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (dueLabel != null) ...[const SizedBox(width: 10), TaskChip(label: dueLabel, tone: tone)],
        ],
      ),
    );
  }

  Widget _meta(BuildContext context, String text) => Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: context.ink.inkMuted),
      );
}
