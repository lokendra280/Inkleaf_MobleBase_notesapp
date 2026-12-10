import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../../features/notes/domain/services/reminder_scheduler.dart';
import '../utils/id.dart';

class NotificationService implements ReminderScheduler {
  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();

  static const _channel = AndroidNotificationDetails(
    'inkleaf_reminders',
    'Note reminders',
    channelDescription: 'Reminders you set on notes and checklists',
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
  }) async {
    // Converting to UTC keeps the absolute instant correct without
    // needing the device's IANA zone name.
    final when = tz.TZDateTime.from(at, tz.UTC);
    await _plugin.zonedSchedule(
      stableHash(noteId),
      title,
      body,
      when,
      const NotificationDetails(android: _channel, iOS: DarwinNotificationDetails()),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      payload: noteId,
    );
  }

  @override
  Future<void> cancel(String noteId) => _plugin.cancel(stableHash(noteId));
}
