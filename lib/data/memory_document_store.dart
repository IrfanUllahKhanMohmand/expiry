import '../../domain/entities/tracked_document.dart';
import '../../domain/repositories/document_store.dart';

class MemoryDocumentStore implements DocumentStore {
  MemoryDocumentStore([List<TrackedDocument> seed = const []])
    : _documents = [...seed];

  final List<TrackedDocument> _documents;

  @override
  Future<List<TrackedDocument>> loadAll() async {
    return List.unmodifiable(_documents);
  }

  @override
  Future<void> save(TrackedDocument document) async {
    _documents.removeWhere((item) => item.id == document.id);
    _documents.add(document);
  }
}
