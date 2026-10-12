import 'package:flutter/material.dart';

import '../../domain/entities/document_kind.dart';
import '../../domain/entities/tracked_document.dart';

class NewDocumentPage extends StatefulWidget {
  const NewDocumentPage({super.key, this.now});

  final DateTime? now;

  @override
  State<NewDocumentPage> createState() => _NewDocumentPageState();
}

class _NewDocumentPageState extends State<NewDocumentPage> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  DocumentKind _kind = DocumentKind.passport;
  late DateTime _expiryDate;

  @override
  void initState() {
    super.initState();
    final today = widget.now ?? DateTime.now();
    _expiryDate = DateTime(today.year + 1, today.month, today.day);
  }

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final today = widget.now ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _expiryDate,
      firstDate: DateTime(today.year, today.month, today.day),
      lastDate: DateTime(today.year + 40),
    );
    if (picked == null) {
      return;
    }
    setState(() => _expiryDate = picked);
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final createdAt = widget.now ?? DateTime.now();
    Navigator.of(context).pop(
      TrackedDocument(
        id: 'doc-${createdAt.millisecondsSinceEpoch}',
        kind: _kind,
        title: _title.text.trim(),
        expiryDate: _expiryDate,
        createdAt: createdAt,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add document')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            DropdownButtonFormField<DocumentKind>(
              value: _kind,
              decoration: const InputDecoration(labelText: 'Type'),
              items: [
                for (final type in DocumentType.catalog)
                  DropdownMenuItem(
                    value: type.kind,
                    child: Text(type.label),
                  ),
              ],
              onChanged: (value) {
                if (value == null) {
                  return;
                }
                setState(() => _kind = value);
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(labelText: 'Title'),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Add a title';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Expiry date'),
              subtitle: Text(
                '${_expiryDate.year}-'
                '${_expiryDate.month.toString().padLeft(2, '0')}-'
                '${_expiryDate.day.toString().padLeft(2, '0')}',
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: _pickDate,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _submit,
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
