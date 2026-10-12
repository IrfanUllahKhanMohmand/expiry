import 'package:flutter/material.dart';

import '../../domain/entities/document_kind.dart';
import '../../domain/entities/reminder.dart';
import '../../domain/entities/tracked_document.dart';
import '../../domain/repositories/document_store.dart';
import 'new_document_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.store, this.now});

  final DocumentStore store;
  final DateTime? now;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<TrackedDocument>> _load = widget.store.loadAll();

  Future<void> _openForm() async {
    final document = await Navigator.of(context).push<TrackedDocument>(
      MaterialPageRoute(
        builder: (context) => NewDocumentPage(now: widget.now),
      ),
    );
    if (document == null) {
      return;
    }
    await widget.store.save(document);
    if (!mounted) {
      return;
    }
    final next = widget.store.loadAll();
    setState(() {
      _load = next;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expiry')),
      floatingActionButton: FloatingActionButton(
        onPressed: _openForm,
        tooltip: 'Add document',
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<TrackedDocument>>(
        future: _load,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Could not open saved documents.'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final documents = snapshot.data!;
          final reminders = upcomingReminders(documents, now: widget.now);

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'Document expiry',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              const Text(
                'Save a CNIC, passport, license, or warranty and get a reminder '
                'before the date passes.',
              ),
              const SizedBox(height: 24),
              Text('Reminders', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              if (reminders.isEmpty)
                const Text('No upcoming reminders yet.')
              else
                ...reminders.map(
                  (reminder) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.notifications_outlined),
                    title: Text(reminder.document.title),
                    subtitle: Text(
                      '${reminder.daysBefore} day${reminder.daysBefore == 1 ? '' : 's'} before · '
                      '${_formatDate(reminder.remindAt)}',
                    ),
                  ),
                ),
              const SizedBox(height: 24),
              Text('Saved', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              if (documents.isEmpty)
                const Text('Nothing saved on this device yet.')
              else
                ...documents.map(
                  (doc) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(doc.title),
                    subtitle: Text(
                      '${doc.kindLabel} · ${_formatDate(doc.expiryDate)}',
                    ),
                  ),
                ),
              const SizedBox(height: 24),
              Text(
                'You can track',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ...DocumentType.catalog.map(
                (type) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(type.label),
                  subtitle: Text(type.hint),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

String _formatDate(DateTime value) {
  final month = value.month.toString().padLeft(2, '0');
  final day = value.day.toString().padLeft(2, '0');
  return '${value.year}-$month-$day';
}
