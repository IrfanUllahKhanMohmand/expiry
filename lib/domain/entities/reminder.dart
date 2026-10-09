import 'tracked_document.dart';

/// Reminder offsets before a document's expiry date.
const defaultReminderOffsets = <Duration>[
  Duration(days: 30),
  Duration(days: 7),
  Duration(days: 1),
];

class ScheduledReminder {
  const ScheduledReminder({
    required this.document,
    required this.remindAt,
    required this.daysBefore,
  });

  final TrackedDocument document;
  final DateTime remindAt;
  final int daysBefore;
}

List<ScheduledReminder> scheduleReminders(
  TrackedDocument document, {
  List<Duration> offsets = defaultReminderOffsets,
  DateTime? now,
}) {
  final today = _dateOnly(now ?? DateTime.now());
  final expiry = _dateOnly(document.expiryDate);

  final reminders = <ScheduledReminder>[];
  for (final offset in offsets) {
    final remindAt = expiry.subtract(offset);
    if (remindAt.isBefore(today)) {
      continue;
    }
    reminders.add(
      ScheduledReminder(
        document: document,
        remindAt: remindAt,
        daysBefore: offset.inDays,
      ),
    );
  }
  return reminders;
}

List<ScheduledReminder> upcomingReminders(
  Iterable<TrackedDocument> documents, {
  List<Duration> offsets = defaultReminderOffsets,
  DateTime? now,
}) {
  final items = documents
      .expand((doc) => scheduleReminders(doc, offsets: offsets, now: now))
      .toList()
    ..sort((a, b) => a.remindAt.compareTo(b.remindAt));
  return items;
}

DateTime _dateOnly(DateTime value) {
  return DateTime(value.year, value.month, value.day);
}
