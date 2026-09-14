import '../entities/tracked_document.dart';

abstract class DocumentStore {
  Future<List<TrackedDocument>> loadAll();

  Future<void> save(TrackedDocument document);
}
