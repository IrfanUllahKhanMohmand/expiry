import 'package:expiry/domain/entities/document_kind.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('catalog covers every document kind once', () {
    expect(DocumentType.catalog, hasLength(DocumentKind.values.length));
    expect(
      DocumentType.catalog.map((type) => type.kind),
      DocumentKind.values,
    );
  });

  test('of returns the matching type', () {
    expect(DocumentType.of(DocumentKind.passport).label, 'Passport');
  });
}
