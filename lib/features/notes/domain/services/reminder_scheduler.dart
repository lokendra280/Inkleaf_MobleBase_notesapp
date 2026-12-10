/// Domain-side port for scheduling note reminders.
/// Implemented by the platform notification service in `core/services`.
abstract interface class ReminderScheduler {
  Future<void> schedule({
    required String noteId,
    required String title,
    required String body,
    required DateTime at,
  });

  Future<void> cancel(String noteId);
}
