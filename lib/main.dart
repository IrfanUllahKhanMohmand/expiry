import 'package:flutter/material.dart';

import 'data/preferences_document_store.dart';
import 'presentation/pages/home_page.dart';

void main() {
  runApp(const ExpiryApp());
}

class ExpiryApp extends StatelessWidget {
  const ExpiryApp({super.key, this.home});

  final Widget? home;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expiry',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8B4513)),
        useMaterial3: true,
      ),
      home: home ?? HomePage(store: PreferencesDocumentStore()),
    );
  }
}
