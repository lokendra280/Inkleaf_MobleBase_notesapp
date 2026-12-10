/// Domain-side port for scheduling note reminders.
/// Implemented by the platform notification service in `core/services`.
abstract interface class ReminderScheduler {
  /// [title] and [body] may be empty; the implementation then shows its own
  /// wording in the app's language. For a locked note pass [isLocked] and no
  /// body, so the notification never reveals what the note says.
  Future<void> schedule({
    required String noteId,
    required String title,
    required String body,
    required DateTime at,
    bool isLocked = false,
  });

  Future<void> cancel(String noteId);
}
