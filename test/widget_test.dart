import 'package:expiry/data/memory_document_store.dart';
import 'package:expiry/domain/entities/document_kind.dart';
import 'package:expiry/domain/entities/tracked_document.dart';
import 'package:expiry/main.dart';
import 'package:expiry/presentation/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final sample = TrackedDocument(
    id: 'doc-1',
    kind: DocumentKind.passport,
    title: 'PK passport',
    expiryDate: DateTime.utc(2028, 3, 15),
    createdAt: DateTime.utc(2026, 9, 14),
  );

  test('round-trips a document through the store', () async {
    final store = MemoryDocumentStore();
    await store.save(sample);
    final loaded = await store.loadAll();
    expect(loaded.single.title, 'PK passport');
    expect(loaded.single.kindLabel, 'Passport');
  });

  testWidgets('lists saved documents and upcoming reminders', (tester) async {
    await tester.pumpWidget(
      ExpiryApp(
        home: HomePage(
          store: MemoryDocumentStore([sample]),
          now: DateTime.utc(2026, 9, 23),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('PK passport'), findsWidgets);
    expect(find.textContaining('Passport'), findsWidgets);
    expect(find.text('Reminders'), findsOneWidget);
    expect(find.textContaining('30 days before'), findsOneWidget);
  });

  testWidgets('adds a document from the form', (tester) async {
    final now = DateTime(2026, 10, 12);
    await tester.pumpWidget(
      ExpiryApp(
        home: HomePage(
          store: MemoryDocumentStore(),
          now: now,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Add document'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField), 'CNIC renewal');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('CNIC renewal'), findsWidgets);
    expect(find.textContaining('Passport'), findsWidgets);
  });
}
