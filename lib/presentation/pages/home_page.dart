import 'package:flutter/material.dart';

import '../../domain/entities/document_kind.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expiry')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            'Document expiry tracker',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          const Text(
            'Save a CNIC, passport, license, or warranty and get a local '
            'reminder before it lapses. Camera and OCR come next.',
          ),
          const SizedBox(height: 24),
          ...DocumentType.catalog.map(
            (type) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(type.label),
              subtitle: Text(type.hint),
            ),
          ),
        ],
      ),
    );
  }
}
