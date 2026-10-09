import 'package:expiry/domain/entities/document_kind.dart';
import 'package:expiry/domain/entities/reminder.dart';
import 'package:expiry/domain/entities/tracked_document.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('schedules 30, 7, and 1 day reminders before expiry', () {
    final document = TrackedDocument(
      id: 'doc-1',
      kind: DocumentKind.passport,
      title: 'PK passport',
      expiryDate: DateTime(2026, 12, 1),
      createdAt: DateTime(2026, 9, 14),
    );

    final reminders = scheduleReminders(
      document,
      now: DateTime(2026, 9, 23),
    );

    expect(reminders.map((item) => item.daysBefore), [30, 7, 1]);
    expect(reminders.first.remindAt, DateTime(2026, 11, 1));
    expect(reminders.last.remindAt, DateTime(2026, 11, 30));
  });

  test('skips reminder dates that have already passed', () {
    final document = TrackedDocument(
      id: 'doc-1',
      kind: DocumentKind.cnic,
      title: 'CNIC',
      expiryDate: DateTime(2026, 10, 5),
      createdAt: DateTime(2026, 9, 14),
    );

    final reminders = scheduleReminders(
      document,
      now: DateTime(2026, 10, 1),
    );

    expect(reminders.map((item) => item.daysBefore), [1]);
    expect(reminders.single.remindAt, DateTime(2026, 10, 4));
  });
}
