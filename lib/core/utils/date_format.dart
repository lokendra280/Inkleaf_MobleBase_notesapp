import 'package:intl/intl.dart';

import '../../l10n/l10n.dart';

/// "3:45 PM" today, "Yesterday", "Mar 4" this year, "Mar 4, 2024" before.
String friendlyDate(AppLocalizations l, DateTime date) {
  final locale = l.localeName;
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(date.year, date.month, date.day);
  final diff = today.difference(day).inDays;
  if (diff == 0) return DateFormat.jm(locale).format(date);
  if (diff == 1) return l.yesterday;
  if (date.year == now.year) return DateFormat.MMMd(locale).format(date);
  return DateFormat.yMMMd(locale).format(date);
}

/// "Today · 6:30 PM", "Tomorrow · 9:00 AM" or "Fri, Mar 7 · 9:00 AM".
String reminderLabel(AppLocalizations l, DateTime date) {
  final locale = l.localeName;
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(date.year, date.month, date.day);
  final diff = day.difference(today).inDays;
  final time = DateFormat.jm(locale).format(date);
  if (diff == 0) return l.todayAt(time);
  if (diff == 1) return l.tomorrowAt(time);
  return l.dateAt(DateFormat.MMMEd(locale).format(date), time);
}

String greeting(AppLocalizations l) {
  final hour = DateTime.now().hour;
  if (hour < 5) return l.greetingLate;
  if (hour < 12) return l.greetingMorning;
  if (hour < 17) return l.greetingAfternoon;
  return l.greetingEvening;
}
