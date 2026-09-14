import 'document_kind.dart';

class TrackedDocument {
  const TrackedDocument({
    required this.id,
    required this.kind,
    required this.title,
    required this.expiryDate,
    required this.createdAt,
  });

  final String id;
  final DocumentKind kind;
  final String title;
  final DateTime expiryDate;
  final DateTime createdAt;

  String get kindLabel => DocumentType.of(kind).label;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'kind': kind.name,
      'title': title,
      'expiryDate': expiryDate.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory TrackedDocument.fromJson(Map<String, dynamic> json) {
    return TrackedDocument(
      id: json['id'] as String,
      kind: DocumentKind.values.byName(json['kind'] as String),
      title: json['title'] as String,
      expiryDate: DateTime.parse(json['expiryDate'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
