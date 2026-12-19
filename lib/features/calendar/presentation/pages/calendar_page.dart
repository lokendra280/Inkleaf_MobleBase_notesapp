import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../../folders/domain/entities/folder.dart';
import '../../../folders/domain/entities/folder_tree.dart';
import '../../../folders/presentation/cubit/folders_cubit.dart';
import '../../../notes/presentation/cubit/notes_cubit.dart';
import '../../../notes/presentation/pages/note_editor_page.dart';
import '../../../notes/presentation/widgets/note_actions.dart';
import '../../../tasks/presentation/task_groups.dart';
import '../cubit/calendar_cubit.dart';
import '../../../../l10n/l10n.dart';

/// The Plan tab, after the design's Planner: a week strip over an hour
/// timeline of reminders (Day), the week's reminders (Week), or the month
/// grid with the day's agenda (Month).
class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key, this.onOpenTasks});

  /// "View" on the not-scheduled card; the shell opens the Tasks tab.
  final VoidCallback? onOpenTasks;

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => CalendarCubit(),
        child: _CalendarView(onOpenTasks: onOpenTasks),
      );
}

/// Opens a new note with a reminder at [at], or none if [at] has passed.
void _planAt(BuildContext context, DateTime at) =>
    NoteEditorPage.open(context, reminderAt: at.isAfter(DateTime.now()) ? at : null);

class _CalendarView extends StatelessWidget {
  const _CalendarView({this.onOpenTasks});

  final VoidCallback? onOpenTasks;

  @override
  Widget build(BuildContext context) {
    final notes = context.select((NotesCubit c) => c.state.notes);
    final folders = context.select((FoldersCubit c) => c.state.folders);
    final locked = folders.lockedIds();
    final cal = context.watch<CalendarCubit>().state;
    final index = CalendarIndex(notes);
    final unscheduled = TaskGroups.from(notes: notes, folders: folders, filter: TaskFilter.all)
        .groups
        .where((g) => g.$1 == TaskBucket.noDate)
        .fold(0, (n, g) => n + g.$2.length);

    bool isLocked(AgendaEntry e) => e.note.isLocked || locked.contains(e.note.folderId);

    final body = switch (cal.view) {
      PlanView.day => <Widget>[
          SliverToBoxAdapter(child: _WeekStrip(index: index, state: cal)),
          SliverToBoxAdapter(
            child: _Timeline(
              day: cal.selected,
              entries: index.on(cal.selected).where((e) => e.isReminder).toList(),
              folders: folders,
              isLocked: isLocked,
            ),
          ),
        ],
      PlanView.week => <Widget>[
          SliverToBoxAdapter(child: _WeekStrip(index: index, state: cal)),
          ..._weekAgenda(context, index, cal, isLocked),
        ],
      PlanView.month => <Widget>[
          SliverToBoxAdapter(child: _MonthPanel(index: index, state: cal)),
          ..._dayAgenda(context, index.on(cal.selected), cal, isLocked),
        ],
    };

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _PlanHeader(state: cal)),
          ...body,
          if (unscheduled > 0 && cal.view != PlanView.month)
            SliverToBoxAdapter(
              child: _UnscheduledCard(
                count: unscheduled,
                onAdd: () {
                  final now = DateTime.now();
                  final d = cal.selected;
                  final hour = DateUtils.isSameDay(d, now) ? now.hour + 1 : 9;
                  _planAt(context, DateTime(d.year, d.month, d.day, hour));
                },
                onView: onOpenTasks,
              ),
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 140)),
        ],
      ),
    );
  }

  List<Widget> _weekAgenda(
    BuildContext context,
    CalendarIndex index,
    CalendarState cal,
    bool Function(AgendaEntry) isLocked,
  ) {
    final l = context.l10n;
    final start = cal.weekStart;
    final days = [for (var i = 0; i < 7; i++) DateTime(start.year, start.month, start.day + i)];
    final withEntries = days.where((d) => index.on(d).isNotEmpty).toList();
    if (withEntries.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: EmptyState(
            icon: const Icon(Icons.event_available_outlined),
            title: l.calendarEmptyTitle,
            message: l.calendarEmptyMessage,
          ),
        ),
      ];
    }
    return [
      for (final d in withEntries) ...[
        SliverToBoxAdapter(
          child: SectionLabel(DateFormat.MMMEd(l.localeName).format(d), padding: const EdgeInsets.fromLTRB(20, 18, 20, 8)),
        ),
        ..._entryList(context, index.on(d), isLocked),
      ],
    ];
  }

  List<Widget> _dayAgenda(
    BuildContext context,
    List<AgendaEntry> agenda,
    CalendarState cal,
    bool Function(AgendaEntry) isLocked,
  ) {
    final l = context.l10n;
    return [
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 12, 6),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  DateFormat.MMMMEEEEd(l.localeName).format(cal.selected),
                  style: AppTheme.serif(size: 17, color: context.ink.ink),
                ),
              ),
              TextButton.icon(
                icon: const Icon(Icons.add_rounded, size: 18),
                label: Text(l.plan),
                onPressed: () => _planAt(context, DateTime(cal.selected.year, cal.selected.month, cal.selected.day, 9)),
              ),
            ],
          ),
        ),
      ),
      if (agenda.isEmpty)
        SliverToBoxAdapter(
          child: EmptyState(
            icon: const Icon(Icons.event_available_outlined),
            title: l.calendarEmptyTitle,
            message: l.calendarEmptyMessage,
          ),
        )
      else
        ..._entryList(context, agenda, isLocked),
    ];
  }

  List<Widget> _entryList(BuildContext context, List<AgendaEntry> agenda, bool Function(AgendaEntry) isLocked) => [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverList.separated(
            itemCount: agenda.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, i) {
              final e = agenda[i];
              final locked = isLocked(e);
              return _AgendaTile(
                key: ValueKey('${e.note.id}-${e.isReminder}'),
                entry: e,
                locked: locked,
                onTap: () => openNote(context, e.note, locked: locked),
                onLongPress: () => showNoteActions(context, e.note, locked: locked),
              );
            },
          ),
        ),
      ];
}

/// "December" with the Day / Week / Month switch, and a way back to today.
class _PlanHeader extends StatelessWidget {
  const _PlanHeader({required this.state});
  final CalendarState state;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    final cubit = context.read<CalendarCubit>();
    final shown = state.view == PlanView.month ? state.focused : state.selected;
    final isToday = DateUtils.isSameDay(state.selected, DateTime.now());

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  DateFormat.MMMM(l.localeName).format(shown),
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, letterSpacing: -0.5, color: ink.ink),
                ),
              ),
            ),
          ),
          if (!isToday)
            TextButton(
              onPressed: cubit.jumpToToday,
              style: TextButton.styleFrom(minimumSize: const Size(44, 44), padding: const EdgeInsets.symmetric(horizontal: 8)),
              child: Text(l.today, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
            ),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: context.isDark ? ink.line : const Color(0xFFECEEF5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (v, label) in [(PlanView.day, l.planDay), (PlanView.week, l.planWeek), (PlanView.month, l.planMonth)])
                  Semantics(
                    selected: v == state.view,
                    button: true,
                    child: GestureDetector(
                      onTap: () => cubit.setView(v),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 160),
                        height: 36,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: v == state.view ? ink.panel : Colors.transparent,
                          borderRadius: BorderRadius.circular(9),
                          boxShadow: v == state.view
                              ? const [BoxShadow(color: Color(0x1A0F1222), blurRadius: 3, offset: Offset(0, 1))]
                              : null,
                        ),
                        child: Text(
                          label,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: v == state.view ? ink.ink : ink.inkMuted,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Seven day chips, Monday to Sunday; swipe for the next or previous week.
class _WeekStrip extends StatelessWidget {
  const _WeekStrip({required this.index, required this.state});

  final CalendarIndex index;
  final CalendarState state;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    final cubit = context.read<CalendarCubit>();
    final start = state.weekStart;
    final today = DateTime.now();

    return GestureDetector(
      onHorizontalDragEnd: (d) {
        final v = d.primaryVelocity ?? 0;
        if (v.abs() < 200) return;
        cubit.shiftWeek(v < 0 ? 1 : -1);
      },
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
        child: Row(
          children: [
            for (var i = 0; i < 7; i++) ...[
              if (i > 0) const SizedBox(width: 6),
              Expanded(
                child: Builder(builder: (context) {
                  final day = DateTime(start.year, start.month, start.day + i);
                  final selected = DateUtils.isSameDay(day, state.selected);
                  final isToday = DateUtils.isSameDay(day, today);
                  final busy = index.on(day).any((e) => e.isReminder);
                  final fg = selected ? Colors.white : ink.ink;
                  return Semantics(
                    selected: selected,
                    button: true,
                    label: DateFormat.MMMMEEEEd(l.localeName).format(day),
                    excludeSemantics: true,
                    child: GestureDetector(
                      onTap: () => cubit.selectDay(day),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 160),
                        height: 78,
                        decoration: BoxDecoration(
                          gradient: selected ? AppPalette.brandGradient : null,
                          color: selected ? null : ink.panel,
                          borderRadius: BorderRadius.circular(18),
                          border: selected ? null : Border.all(color: isToday ? ink.accent : ink.line),
                          boxShadow: selected
                              ? [BoxShadow(color: AppPalette.brandIndigo.withValues(alpha: 0.35), blurRadius: 16, offset: const Offset(0, 8))]
                              : null,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                DateFormat.E(l.localeName).format(day),
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: selected ? Colors.white.withValues(alpha: 0.9) : ink.inkMuted,
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text('${day.day}', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: fg)),
                            const SizedBox(height: 4),
                            Container(
                              width: 5,
                              height: 5,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: busy ? (selected ? Colors.white : ink.accent) : Colors.transparent,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// The Day view: hour lines, a block for each reminder, and a red line at
/// the current time. Tapping an empty slot plans something there.
class _Timeline extends StatelessWidget {
  const _Timeline({required this.day, required this.entries, required this.folders, required this.isLocked});

  final DateTime day;
  final List<AgendaEntry> entries;
  final List<Folder> folders;
  final bool Function(AgendaEntry) isLocked;

  static const _hourHeight = 72.0;
  static const _labelWidth = 48.0;
  static const _blockMinutes = 40;

  /// Event tints when a note has no folder colour, as on the design.
  static const _tints = [
    Color(0xFF2FC6F2),
    AppPalette.brandViolet,
    Color(0xFFE0782F),
    AppPalette.brandBlue,
    Color(0xFF12A37F),
  ];

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    final now = DateTime.now();
    final isToday = DateUtils.isSameDay(day, now);

    var first = 8, last = 18;
    for (final e in entries) {
      first = math.min(first, e.at.hour);
      last = math.max(last, e.at.hour + 1);
    }
    if (isToday) {
      first = math.min(first, now.hour);
      last = math.max(last, now.hour + 1);
    }
    last = math.min(last, 24);
    final height = (last - first) * _hourHeight + 12;
    double y(DateTime t) => (t.hour - first + t.minute / 60) * _hourHeight + 6;

    // Overlapping blocks sit side by side: each takes the first free column,
    // and every block in a cluster shares that cluster's width.
    final cols = <int>[];
    final clusterOf = <int>[];
    final clusterWidth = <int>[];
    final columnEnds = <DateTime>[];
    DateTime? clusterEnd;
    for (final e in entries) {
      final end = e.at.add(const Duration(minutes: _blockMinutes));
      if (clusterEnd == null || !e.at.isBefore(clusterEnd)) {
        clusterWidth.add(0);
        columnEnds.clear();
        clusterEnd = end;
      } else if (end.isAfter(clusterEnd)) {
        clusterEnd = end;
      }
      var c = columnEnds.indexWhere((t) => !e.at.isBefore(t));
      if (c == -1) {
        c = columnEnds.length;
        columnEnds.add(end);
      } else {
        columnEnds[c] = end;
      }
      cols.add(c);
      clusterOf.add(clusterWidth.length - 1);
      clusterWidth[clusterWidth.length - 1] = math.max(clusterWidth.last, c + 1);
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (entries.isEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(l.planDayEmpty, style: TextStyle(fontSize: 13, color: ink.inkMuted)),
            ),
          LayoutBuilder(builder: (context, box) {
            final lane = box.maxWidth - _labelWidth;
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapUp: (d) {
                if (d.localPosition.dx < _labelWidth) return;
                final hours = (d.localPosition.dy - 6) / _hourHeight;
                final minutes = ((hours * 60) / 30).floor() * 30;
                _planAt(context, DateTime(day.year, day.month, day.day, first).add(Duration(minutes: minutes)));
              },
              child: SizedBox(
                height: height,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    for (var h = first; h <= last; h++)
                      Positioned(
                        top: (h - first) * _hourHeight,
                        left: 0,
                        right: 0,
                        child: Row(
                          children: [
                            SizedBox(
                              width: _labelWidth,
                              child: Text(
                                h == 24 ? '' : DateFormat.j(l.localeName).format(DateTime(2000, 1, 1, h)),
                                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: ink.inkMuted),
                              ),
                            ),
                            Expanded(child: Container(height: 1, color: ink.line)),
                          ],
                        ),
                      ),
                    for (var i = 0; i < entries.length; i++)
                      Positioned(
                        top: y(entries[i].at) + 2,
                        left: _labelWidth + lane * cols[i] / clusterWidth[clusterOf[i]],
                        width: lane / clusterWidth[clusterOf[i]] - (clusterWidth[clusterOf[i]] > 1 ? 4 : 0),
                        height: _blockMinutes / 60 * _hourHeight - 4,
                        child: _EventBlock(
                          entry: entries[i],
                          locked: isLocked(entries[i]),
                          color: _colorFor(entries[i]),
                        ),
                      ),
                    if (isToday)
                      Positioned(
                        top: y(now) - 5,
                        left: _labelWidth - 5,
                        right: 0,
                        child: IgnorePointer(
                          child: Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(color: ink.danger, shape: BoxShape.circle),
                              ),
                              Expanded(child: Container(height: 2, color: ink.danger)),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Color _colorFor(AgendaEntry e) {
    final folder = folders.where((f) => f.id == e.note.folderId).firstOrNull;
    if (folder != null) return AppPalette.folderColor(folder.colorIndex);
    return _tints[e.note.colorIndex % _tints.length];
  }
}

class _EventBlock extends StatelessWidget {
  const _EventBlock({required this.entry, required this.locked, required this.color});

  final AgendaEntry entry;
  final bool locked;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final dark = context.isDark;
    final note = entry.note;
    final title = locked ? l.locked : (note.title.trim().isEmpty ? l.untitledNote : note.title.trim());
    final fg = dark ? Color.lerp(color, Colors.white, 0.55)! : Color.lerp(color, const Color(0xFF0F1222), 0.55)!;
    final radius = BorderRadius.circular(12);

    return Material(
      color: color.withValues(alpha: dark ? 0.22 : 0.14),
      shape: RoundedRectangleBorder(borderRadius: radius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => openNote(context, note, locked: locked),
        onLongPress: () => showNoteActions(context, note, locked: locked),
        child: Container(
          decoration: BoxDecoration(border: Border(left: BorderSide(color: color, width: 3))),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          alignment: Alignment.centerLeft,
          child: Row(
            children: [
              Flexible(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: fg),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                DateFormat.jm(l.localeName).format(entry.at),
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: fg.withValues(alpha: 0.8)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Dashed card: how many checklist items have no reminder yet.
class _UnscheduledCard extends StatelessWidget {
  const _UnscheduledCard({required this.count, required this.onAdd, this.onView});

  final int count;
  final VoidCallback onAdd;
  final VoidCallback? onView;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: CustomPaint(
        painter: _DashedBorder(color: ink.accent.withValues(alpha: 0.35), radius: 18),
        child: Container(
          decoration: BoxDecoration(color: ink.panel, borderRadius: BorderRadius.circular(18)),
          padding: const EdgeInsets.fromLTRB(10, 10, 6, 10),
          child: Row(
            children: [
              Tooltip(
                message: l.newPlan,
                child: Material(
                  color: ink.accentSoft,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: onAdd,
                    child: SizedBox.square(
                      dimension: 44,
                      child: Icon(Icons.add_rounded, color: ink.onAccentSoft, semanticLabel: l.newPlan),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.unscheduledCount(count),
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: ink.ink)),
                    const SizedBox(height: 1),
                    Text(l.unscheduledHint,
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: ink.inkMuted)),
                  ],
                ),
              ),
              if (onView != null)
                TextButton(
                  onPressed: onView,
                  style: TextButton.styleFrom(foregroundColor: ink.onAccentSoft, minimumSize: const Size(44, 44)),
                  child: Text(l.viewTasks, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashedBorder extends CustomPainter {
  const _DashedBorder({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()..addRRect(RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)));
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = color;
    for (final metric in path.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 9) {
        canvas.drawPath(metric.extractPath(d, math.min(d + 5, metric.length)), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorder old) => old.color != color || old.radius != radius;
}

class _MonthPanel extends StatelessWidget {
  const _MonthPanel({required this.index, required this.state});

  final CalendarIndex index;
  final CalendarState state;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final cubit = context.read<CalendarCubit>();
    final focused = state.focused;

    Widget cell(DateTime day, {bool today = false, bool selected = false}) =>
        _DayCell(day: day, count: index.on(day).length, today: today, selected: selected);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
      decoration: BoxDecoration(color: ink.panel, borderRadius: BorderRadius.circular(24)),
      child: Column(
        children: [
          Row(
            children: [
              BarIconButton(
                icon: const Icon(Icons.chevron_left_rounded),
                tooltip: context.l10n.previousMonth,
                onPressed: () => cubit.showMonth(DateTime(focused.year, focused.month - 1)),
              ),
              Expanded(
                child: Text(
                  DateFormat.yMMMM(context.l10n.localeName).format(focused),
                  textAlign: TextAlign.center,
                  style: AppTheme.serif(size: 16, color: ink.ink),
                ),
              ),
              BarIconButton(
                icon: const Icon(Icons.chevron_right_rounded),
                tooltip: context.l10n.nextMonth,
                onPressed: () => cubit.showMonth(DateTime(focused.year, focused.month + 1)),
              ),
            ],
          ),
          TableCalendar<Object>(
            firstDay: DateTime.utc(2000, 1, 1),
            lastDay: DateTime.utc(2100, 12, 31),
            focusedDay: focused,
            headerVisible: false,
            rowHeight: 44,
            daysOfWeekHeight: 22,
            startingDayOfWeek: StartingDayOfWeek.monday,
            availableGestures: AvailableGestures.horizontalSwipe,
            selectedDayPredicate: (d) => isSameDay(d, state.selected),
            onDaySelected: (selected, f) => cubit.selectDay(selected, focused: f),
            onPageChanged: cubit.showMonth,
            calendarStyle: const CalendarStyle(outsideDaysVisible: false),
            calendarBuilders: CalendarBuilders(
              dowBuilder: (context, day) => Center(
                child: Text(
                  DateFormat('EEEEE', context.l10n.localeName).format(day),
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: ink.inkMuted),
                ),
              ),
              defaultBuilder: (context, day, _) => cell(day),
              todayBuilder: (context, day, _) => cell(day, today: true),
              selectedBuilder: (context, day, _) => cell(day, selected: true),
              markerBuilder: (context, day, events) => const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({required this.day, required this.count, this.today = false, this.selected = false});

  final DateTime day;
  final int count;
  final bool today;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final bg = selected ? ink.accent : (today ? ink.accentSoft : Colors.transparent);
    final fg = selected ? ink.onAccent : (today ? ink.onAccentSoft : ink.ink);
    return Semantics(
      label: [
        DateFormat.MMMMd(context.l10n.localeName).format(day),
        if (count > 0) context.l10n.itemCount(count),
      ].join(', '),
      selected: selected,
      excludeSemantics: true,
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
            child: Text(
              '${day.day}',
              style: TextStyle(
                fontSize: 14,
                color: fg,
                fontWeight: selected || today ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ),
          const SizedBox(height: 2),
          SizedBox(
            height: 4,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < count.clamp(0, 3); i++)
                  Container(
                    width: 4,
                    height: 4,
                    margin: const EdgeInsets.symmetric(horizontal: 1),
                    decoration: BoxDecoration(color: ink.reminder, shape: BoxShape.circle),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AgendaTile extends StatelessWidget {
  const _AgendaTile({
    super.key,
    required this.entry,
    required this.locked,
    required this.onTap,
    required this.onLongPress,
  });

  final AgendaEntry entry;
  final bool locked;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final note = entry.note;
    final l = context.l10n;
    final title = note.title.trim().isEmpty ? l.untitledNote : note.title.trim();
    final preview = note.previewText.trim().split('\n').first;
    final subtitle = locked ? l.locked : (preview.isNotEmpty ? preview : (entry.isReminder ? l.reminder : l.written));
    // 12-hour locales show "6:30" over "PM"; 24-hour ones show just "18:30".
    final fullTime = DateFormat.jm(l.localeName).format(entry.at);
    final period = DateFormat('a', l.localeName).format(entry.at);
    final twelveHour = fullTime.contains(period);
    final time = twelveHour ? fullTime.replaceFirst(period, '').trim() : fullTime;
    final bg = AppPalette.noteColor(note.colorIndex, Theme.of(context).brightness);

    return InkSurface(
      color: bg,
      radius: 18,
      border: note.colorIndex == 0 ? BorderSide(color: ink.line) : null,
      onTap: onTap,
      onLongPress: onLongPress,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: IntrinsicHeight(
        child: Row(
          children: [
            SizedBox(
              width: 52,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(time, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: ink.ink)),
                  if (twelveHour) Text(period, style: TextStyle(fontSize: 11, color: ink.inkMuted)),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(width: 2, decoration: BoxDecoration(color: ink.line, borderRadius: BorderRadius.circular(1))),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(title,
                      maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTheme.serif(size: 15, color: ink.ink)),
                  const SizedBox(height: 2),
                  Text(subtitle,
                      maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: ink.inkBody)),
                ],
              ),
            ),
            if (entry.isReminder) ...[
              const SizedBox(width: 8),
              note.hasActiveReminder
                  ? AppIcon(AppIcons.reminder, size: 16, color: ink.inkMuted)
                  : Icon(Icons.alarm_off_rounded, size: 16, color: ink.inkMuted),
            ],
          ],
        ),
      ),
    );
  }
}
