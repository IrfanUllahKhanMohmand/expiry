import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/tracked_document.dart';
import '../../domain/repositories/document_store.dart';

class PreferencesDocumentStore implements DocumentStore {
  PreferencesDocumentStore([this._preferences]);

  static const _key = 'expiry.documents';

  SharedPreferences? _preferences;

  Future<SharedPreferences> _prefs() async {
    return _preferences ??= await SharedPreferences.getInstance();
  }

  @override
  Future<List<TrackedDocument>> loadAll() async {
    final raw = (await _prefs()).getString(_key);
    if (raw == null || raw.isEmpty) {
      return const [];
    }
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((item) => TrackedDocument.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> save(TrackedDocument document) async {
    final current = [...await loadAll()];
    current.removeWhere((item) => item.id == document.id);
    current.add(document);
    await (await _prefs()).setString(
      _key,
      jsonEncode(current.map((item) => item.toJson()).toList()),
    );
  }
}
