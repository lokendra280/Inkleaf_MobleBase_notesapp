import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../notes/domain/services/reminder_scheduler.dart';
import '../../../../l10n/l10n.dart';

enum FocusMode { focus, short, long }

/// Sessions in one round; the last focus of a round is followed by a long break.
const focusRoundLength = 4;

class FocusSettings extends Equatable {
  const FocusSettings({this.focus = 25, this.short = 5, this.long = 15, this.alert = true, this.autoStart = false});

  /// Minutes per mode.
  final int focus;
  final int short;
  final int long;

  /// Post a notification when the time is up, even with the app closed.
  final bool alert;

  /// Start the next break or session straight away.
  final bool autoStart;

  int minutes(FocusMode m) => switch (m) {
        FocusMode.focus => focus,
        FocusMode.short => short,
        FocusMode.long => long,
      };

  FocusSettings copyWith({int? focus, int? short, int? long, bool? alert, bool? autoStart}) => FocusSettings(
        focus: focus ?? this.focus,
        short: short ?? this.short,
        long: long ?? this.long,
        alert: alert ?? this.alert,
        autoStart: autoStart ?? this.autoStart,
      );

  @override
  List<Object?> get props => [focus, short, long, alert, autoStart];
}

class FocusState extends Equatable {
  const FocusState({
    required this.settings,
    required this.remaining,
    this.mode = FocusMode.focus,
    this.session = 1,
    this.endsAt,
    this.taskNoteId,
    this.taskItemId,
  });

  final FocusSettings settings;
  final FocusMode mode;

  /// 1-based position in the round of [focusRoundLength] sessions.
  final int session;
  final Duration remaining;

  /// When the running timer reaches zero; null while paused or stopped.
  final DateTime? endsAt;

  /// The checklist item being worked on, if one was picked.
  final String? taskNoteId;
  final String? taskItemId;

  bool get isRunning => endsAt != null;
  Duration get total => Duration(minutes: settings.minutes(mode));
  double get progress => total.inSeconds == 0 ? 0 : 1 - remaining.inSeconds / total.inSeconds;

  FocusState copyWith({
    FocusSettings? settings,
    FocusMode? mode,
    int? session,
    Duration? remaining,
    DateTime? Function()? endsAt,
    String? Function()? taskNoteId,
    String? Function()? taskItemId,
  }) =>
      FocusState(
        settings: settings ?? this.settings,
        mode: mode ?? this.mode,
        session: session ?? this.session,
        remaining: remaining ?? this.remaining,
        endsAt: endsAt != null ? endsAt() : this.endsAt,
        taskNoteId: taskNoteId != null ? taskNoteId() : this.taskNoteId,
        taskItemId: taskItemId != null ? taskItemId() : this.taskItemId,
      );

  @override
  List<Object?> get props => [settings, mode, session, remaining, endsAt, taskNoteId, taskItemId];
}

/// A Pomodoro-style timer. It counts down to a fixed end time, so it stays
/// right while the app is in the background.
class FocusCubit extends Cubit<FocusState> {
  FocusCubit({
    required SharedPreferences prefs,
    required ReminderScheduler alerts,
    Future<void> Function()? requestAlertPermission,
    DateTime Function()? clock,
    this.onFinished,
    String? taskNoteId,
    String? taskItemId,
  })  : _prefs = prefs,
        _alerts = alerts,
        _requestPermission = requestAlertPermission,
        _now = clock ?? DateTime.now,
        super(_initial(prefs, taskNoteId, taskItemId));

  final SharedPreferences _prefs;
  final ReminderScheduler _alerts;
  final Future<void> Function()? _requestPermission;
  final DateTime Function() _now;

  /// Called when a timer runs out while the page is open (for a haptic).
  final void Function()? onFinished;

  Timer? _ticker;

  /// Id the alert notification is scheduled under.
  static const alertId = 'inkleaf-focus-timer';

  static const _kFocus = 'focus.minutes.focus';
  static const _kShort = 'focus.minutes.short';
  static const _kLong = 'focus.minutes.long';
  static const _kAlert = 'focus.alert';
  static const _kAuto = 'focus.autoStart';

  static FocusState _initial(SharedPreferences p, String? noteId, String? itemId) {
    const d = FocusSettings();
    final settings = FocusSettings(
      focus: p.getInt(_kFocus) ?? d.focus,
      short: p.getInt(_kShort) ?? d.short,
      long: p.getInt(_kLong) ?? d.long,
      alert: p.getBool(_kAlert) ?? d.alert,
      autoStart: p.getBool(_kAuto) ?? d.autoStart,
    );
    return FocusState(
      settings: settings,
      remaining: Duration(minutes: settings.focus),
      taskNoteId: noteId,
      taskItemId: itemId,
    );
  }

  void start() {
    if (state.isRunning || state.remaining <= Duration.zero) return;
    final endsAt = _now().add(state.remaining);
    emit(state.copyWith(endsAt: () => endsAt));
    _startTicker();
    _scheduleAlert(endsAt);
  }

  void pause() {
    if (!state.isRunning) return;
    _stopTicker();
    emit(state.copyWith(remaining: _left(), endsAt: () => null));
  }

  void toggle() => state.isRunning ? pause() : start();

  /// Back to the full length of the current mode, stopped.
  void restart() {
    _stopTicker();
    emit(state.copyWith(remaining: state.total, endsAt: () => null));
  }

  /// Ends the current mode early and moves on to the next.
  void skip() => _advance(autoStart: false);

  void selectMode(FocusMode mode) {
    _stopTicker();
    emit(state.copyWith(mode: mode, remaining: Duration(minutes: state.settings.minutes(mode)), endsAt: () => null));
  }

  void selectTask(String? noteId, String? itemId) =>
      emit(state.copyWith(taskNoteId: () => noteId, taskItemId: () => itemId));

  Future<void> updateSettings(FocusSettings s) async {
    final lengthChanged = s.minutes(state.mode) != state.settings.minutes(state.mode);
    emit(state.copyWith(settings: s));
    if (lengthChanged && !state.isRunning) {
      emit(state.copyWith(remaining: state.total));
    }
    if (s.alert && state.isRunning) await _scheduleAlert(state.endsAt!);
    if (!s.alert) await _alerts.cancel(alertId);
    await Future.wait([
      _prefs.setInt(_kFocus, s.focus),
      _prefs.setInt(_kShort, s.short),
      _prefs.setInt(_kLong, s.long),
      _prefs.setBool(_kAlert, s.alert),
      _prefs.setBool(_kAuto, s.autoStart),
    ]);
  }

  Future<void> setAlert(bool on) async {
    if (on) await _requestPermission?.call();
    await updateSettings(state.settings.copyWith(alert: on));
  }

  /// Re-reads the clock; the ticker calls this every second.
  void tick() {
    if (!state.isRunning) return;
    final left = _left();
    if (left > Duration.zero) {
      emit(state.copyWith(remaining: left));
      return;
    }
    onFinished?.call();
    _advance(autoStart: state.settings.autoStart);
  }

  void _advance({required bool autoStart}) {
    // Also drops the alert: a finished timer's has fired, a skipped one's must not.
    _stopTicker();
    final FocusMode next;
    var session = state.session;
    if (state.mode == FocusMode.focus) {
      next = session >= focusRoundLength ? FocusMode.long : FocusMode.short;
    } else {
      next = FocusMode.focus;
      session = state.mode == FocusMode.long ? 1 : session + 1;
    }
    emit(state.copyWith(
      mode: next,
      session: session,
      remaining: Duration(minutes: state.settings.minutes(next)),
      endsAt: () => null,
    ));
    if (autoStart) start();
  }

  Duration _left() {
    final end = state.endsAt;
    if (end == null) return state.remaining;
    final left = end.difference(_now());
    // Round up so the display shows 25:00 at the start, 00:01 at the end.
    final secs = (left.inMilliseconds / 1000).ceil();
    return Duration(seconds: secs < 0 ? 0 : secs);
  }

  Future<void> _scheduleAlert(DateTime at) async {
    if (!state.settings.alert) return;
    final l = L10n.current;
    await _alerts.schedule(
      noteId: alertId,
      title: l.focusOpen,
      body: state.mode == FocusMode.focus ? l.focusDoneFocus : l.focusDoneBreak,
      at: at,
    );
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => tick());
  }

  void _stopTicker() {
    _ticker?.cancel();
    _ticker = null;
    _alerts.cancel(alertId);
  }

  @override
  Future<void> close() {
    _ticker?.cancel();
    // Leaving the page stops the timer, so its alert would be a false alarm.
    _alerts.cancel(alertId);
    return super.close();
  }
}
