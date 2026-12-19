import 'package:flutter_test/flutter_test.dart';
import 'package:inkleaf/features/calendar/presentation/cubit/calendar_cubit.dart';
import 'package:inkleaf/features/focus/presentation/cubit/focus_cubit.dart';
import 'package:inkleaf/features/notes/domain/services/reminder_scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeAlerts implements ReminderScheduler {
  final scheduled = <String, DateTime>{};

  @override
  Future<void> schedule({
    required String noteId,
    required String title,
    required String body,
    required DateTime at,
    bool isLocked = false,
  }) async =>
      scheduled[noteId] = at;

  @override
  Future<void> cancel(String noteId) async => scheduled.remove(noteId);
}

void main() {
  group('FocusCubit', () {
    late DateTime now;
    late _FakeAlerts alerts;

    Future<FocusCubit> make({Map<String, Object> prefs = const {}}) async {
      SharedPreferences.setMockInitialValues(prefs);
      return FocusCubit(prefs: await SharedPreferences.getInstance(), alerts: alerts, clock: () => now);
    }

    setUp(() {
      now = DateTime(2026, 12, 14, 9);
      alerts = _FakeAlerts();
    });

    test('counts down from a fixed end time and alerts when it ends', () async {
      final c = await make();
      expect(c.state.remaining, const Duration(minutes: 25));
      c.start();
      expect(alerts.scheduled[FocusCubit.alertId], DateTime(2026, 12, 14, 9, 25));

      now = now.add(const Duration(minutes: 10, seconds: 30));
      c.tick();
      expect(c.state.remaining, const Duration(minutes: 14, seconds: 30));

      c.pause();
      expect(c.state.isRunning, isFalse);
      expect(alerts.scheduled, isEmpty);
      await c.close();
    });

    test('focus → short break ×3, then a long break, then a new round', () async {
      final c = await make();
      final seen = <String>[];
      for (var i = 0; i < 8; i++) {
        seen.add('${c.state.mode.name}${c.state.session}');
        c.start();
        now = now.add(c.state.remaining);
        c.tick();
      }
      seen.add('${c.state.mode.name}${c.state.session}');
      expect(seen, [
        'focus1', 'short1', 'focus2', 'short2', 'focus3', 'short3', 'focus4', 'long4', 'focus1', //
      ]);
      expect(c.state.isRunning, isFalse, reason: 'auto-start is off by default');
      await c.close();
    });

    test('auto-start runs the next mode; lengths are saved', () async {
      final c = await make(prefs: {'focus.minutes.short': 3, 'focus.autoStart': true});
      expect(c.state.settings.short, 3);
      c.start();
      now = now.add(const Duration(minutes: 25));
      c.tick();
      expect(c.state.mode, FocusMode.short);
      expect(c.state.isRunning, isTrue);
      expect(c.state.remaining, const Duration(minutes: 3));

      await c.updateSettings(c.state.settings.copyWith(focus: 50));
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('focus.minutes.focus'), 50);
      await c.close();
      expect(alerts.scheduled, isEmpty, reason: 'leaving the page drops the alert');
    });
  });

  test('week starts on Monday, even across a month end', () {
    final s = CalendarState(selected: DateTime(2027, 1, 2)); // a Saturday
    expect(s.weekStart, DateTime(2026, 12, 28));
    final c = CalendarCubit()..selectDay(DateTime(2026, 12, 30));
    c.shiftWeek(1);
    expect(c.state.selected, DateTime(2027, 1, 6));
  });
}
