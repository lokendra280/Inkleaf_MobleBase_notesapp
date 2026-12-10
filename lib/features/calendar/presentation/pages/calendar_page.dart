import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../../folders/domain/entities/folder_tree.dart';
import '../../../folders/presentation/cubit/folders_cubit.dart';
import '../../../notes/presentation/cubit/notes_cubit.dart';
import '../../../notes/presentation/pages/note_editor_page.dart';
import '../../../notes/presentation/widgets/note_actions.dart';
import '../cubit/calendar_cubit.dart';

/// Agenda view: notes appear on the day they were written and on the
/// day of their reminder.
class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => CalendarCubit(),
        child: const _CalendarView(),
      );
}

class _CalendarView extends StatelessWidget {
  const _CalendarView();

  @override
  Widget build(BuildContext context) {
    final notes = context.select((NotesCubit c) => c.state.notes);
    final locked = context.select((FoldersCubit c) => c.state.folders.lockedIds());
    final cal = context.watch<CalendarCubit>().state;
    final index = CalendarIndex(notes);
    final agenda = index.on(cal.selected);
    final isToday = DateUtils.isSameDay(cal.selected, DateTime.now());

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: ScreenHeader(
              title: 'Calendar',
              actions: [
                if (!isToday)
                  TextButton(
                    onPressed: context.read<CalendarCubit>().jumpToToday,
                    child: const Text('Today'),
                  ),
              ],
            ),
          ),
          SliverToBoxAdapter(child: _MonthPanel(index: index, state: cal)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 6),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      DateFormat('EEEE, MMMM d').format(cal.selected),
                      style: AppTheme.serif(size: 17, color: context.ink.ink),
                    ),
                  ),
                  TextButton.icon(
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('Plan'),
                    onPressed: () {
                      final at = DateTime(cal.selected.year, cal.selected.month, cal.selected.day, 9);
                      NoteEditorPage.open(context, reminderAt: at.isAfter(DateTime.now()) ? at : null);
                    },
                  ),
                ],
              ),
            ),
          ),
          if (agenda.isEmpty)
            const SliverToBoxAdapter(
              child: EmptyState(
                icon: Icons.event_available_outlined,
                title: 'A quiet day',
                message: 'No notes or reminders here yet. Tap Plan to add one.',
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList.separated(
                itemCount: agenda.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, i) {
                  final e = agenda[i];
                  final isLocked = e.note.isLocked || locked.contains(e.note.folderId);
                  return _AgendaTile(
                    key: ValueKey('${e.note.id}-${e.isReminder}'),
                    entry: e,
                    locked: isLocked,
                    onTap: () => openNote(context, e.note, locked: isLocked),
                    onLongPress: () => showNoteActions(context, e.note, locked: isLocked),
                  );
                },
              ),
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 140)),
        ],
      ),
    );
  }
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
                icon: Icons.chevron_left_rounded,
                tooltip: 'Previous month',
                onPressed: () => cubit.showMonth(DateTime(focused.year, focused.month - 1)),
              ),
              Expanded(
                child: Text(
                  DateFormat('MMMM y').format(focused),
                  textAlign: TextAlign.center,
                  style: AppTheme.serif(size: 16, color: ink.ink),
                ),
              ),
              BarIconButton(
                icon: Icons.chevron_right_rounded,
                tooltip: 'Next month',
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
                  DateFormat.E().format(day).substring(0, 1),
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
      label: '${DateFormat.MMMMd().format(day)}${count > 0 ? ', $count ${count == 1 ? 'item' : 'items'}' : ''}',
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
    final title = note.title.trim().isEmpty ? 'Untitled note' : note.title.trim();
    final preview = note.previewText.trim().split('\n').first;
    final subtitle = locked ? 'Locked' : (preview.isNotEmpty ? preview : (entry.isReminder ? 'Reminder' : 'Written'));
    final bg = AppPalette.noteColor(note.colorIndex, Theme.of(context).brightness);

    return Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: note.colorIndex == 0 ? BorderSide(color: ink.line) : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: IntrinsicHeight(
            child: Row(
              children: [
                SizedBox(
                  width: 52,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(DateFormat('h:mm').format(entry.at),
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: ink.ink)),
                      Text(DateFormat('a').format(entry.at), style: TextStyle(fontSize: 11, color: ink.inkMuted)),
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
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.serif(size: 15, color: ink.ink)),
                      const SizedBox(height: 2),
                      Text(subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12, color: ink.inkBody)),
                    ],
                  ),
                ),
                if (entry.isReminder) ...[
                  const SizedBox(width: 8),
                  Icon(
                    note.hasActiveReminder ? Icons.alarm_rounded : Icons.alarm_off_rounded,
                    size: 16,
                    color: ink.inkMuted,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
