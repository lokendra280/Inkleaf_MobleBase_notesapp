import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../../features/notes/domain/services/reminder_scheduler.dart';
import '../utils/id.dart';
import '../../l10n/l10n.dart';

class NotificationService implements ReminderScheduler {
  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();

  // A getter so the channel is named in the app's language when Android
  // first creates it.
  static AndroidNotificationDetails get _channel => AndroidNotificationDetails(
    'inkleaf_reminders',
    L10n.current.reminderChannelName,
    channelDescription: L10n.current.reminderChannelDescription,
    importance: Importance.high,
    priority: Priority.high,
  );

  Future<void> init() async {
    tzdata.initializeTimeZones();
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    );
    await _plugin.initialize(settings);
  }

  /// Ask for notification (Android 13+/iOS) and exact-alarm (Android 14+)
  /// permission. Called the first time the user sets a reminder.
  Future<void> requestPermissions() async {
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await android?.requestNotificationsPermission();
    await android?.requestExactAlarmsPermission();
    await _plugin
        .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);
  }

  @override
  Future<void> schedule({
    required String noteId,
    required String title,
    required String body,
    required DateTime at,
    bool isLocked = false,
  }) async {
    final l = L10n.current;
    // Converting to UTC keeps the absolute instant correct without
    // needing the device's IANA zone name.
    final when = tz.TZDateTime.from(at, tz.UTC);
    await _plugin.zonedSchedule(
      stableHash(noteId),
      title.isEmpty ? l.reminderFallbackTitle : title,
      isLocked ? l.reminderLockedBody : (body.isEmpty ? l.reminderEmptyBody : body),
      when,
      NotificationDetails(android: _channel, iOS: const DarwinNotificationDetails()),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      payload: noteId,
    );
  }

  @override
  Future<void> cancel(String noteId) => _plugin.cancel(stableHash(noteId));
}
