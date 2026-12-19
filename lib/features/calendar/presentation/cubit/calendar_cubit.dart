import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../notes/domain/entities/note.dart';

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// One line in the day agenda: a note and the time it belongs to that day.
class AgendaEntry extends Equatable {
  const AgendaEntry({required this.note, required this.at, required this.isReminder});

  final Note note;

  /// Reminder time if the reminder falls on this day, otherwise creation time.
  final DateTime at;
  final bool isReminder;

  @override
  List<Object?> get props => [note, at, isReminder];
}

/// Notes grouped by calendar day: a note shows on the day it was written
/// and on the day of its reminder.
class CalendarIndex {
  CalendarIndex(List<Note> notes) {
    for (final n in notes) {
      final created = _day(n.createdAt);
      final reminder = n.reminderAt == null ? null : _day(n.reminderAt!);
      if (reminder != null) {
        (_byDay[reminder] ??= []).add(AgendaEntry(note: n, at: n.reminderAt!, isReminder: true));
      }
      if (created != reminder) {
        (_byDay[created] ??= []).add(AgendaEntry(note: n, at: n.createdAt, isReminder: false));
      }
    }
    for (final list in _byDay.values) {
      list.sort((a, b) => a.at.compareTo(b.at));
    }
  }

  final _byDay = <DateTime, List<AgendaEntry>>{};

  List<AgendaEntry> on(DateTime day) => _byDay[_day(day)] ?? const [];
}

/// How the Plan tab lays out time.
enum PlanView { day, week, month }

class CalendarState extends Equatable {
  CalendarState({DateTime? selected, DateTime? focused, this.view = PlanView.day})
      : selected = _day(selected ?? DateTime.now()),
        focused = focused ?? selected ?? DateTime.now();

  final PlanView view;

  /// Monday of the week [selected] falls in.
  DateTime get weekStart => DateTime(selected.year, selected.month, selected.day - (selected.weekday - DateTime.monday));

  final DateTime selected;

  /// Month the grid shows (can differ from [selected] while paging).
  final DateTime focused;

  @override
  List<Object?> get props => [selected, focused, view];
}

class CalendarCubit extends Cubit<CalendarState> {
  CalendarCubit() : super(CalendarState());

  void selectDay(DateTime day, {DateTime? focused}) =>
      emit(CalendarState(selected: day, focused: focused ?? day, view: state.view));

  void showMonth(DateTime focused) =>
      emit(CalendarState(selected: state.selected, focused: focused, view: state.view));

  void setView(PlanView view) => emit(CalendarState(selected: state.selected, focused: state.selected, view: view));

  /// Moves the selection a week back or forward.
  void shiftWeek(int weeks) =>
      selectDay(DateTime(state.selected.year, state.selected.month, state.selected.day + 7 * weeks));

  void jumpToToday() => selectDay(DateTime.now());
}
