enum DocumentKind { cnic, passport, drivingLicense, warranty }

class DocumentType {
  const DocumentType({
    required this.kind,
    required this.label,
    required this.hint,
  });

  final DocumentKind kind;
  final String label;
  final String hint;

  static const catalog = <DocumentType>[
    DocumentType(
      kind: DocumentKind.cnic,
      label: 'CNIC',
      hint: 'National identity card expiry',
    ),
    DocumentType(
      kind: DocumentKind.passport,
      label: 'Passport',
      hint: 'Travel document expiry',
    ),
    DocumentType(
      kind: DocumentKind.drivingLicense,
      label: 'Driving license',
      hint: 'License expiry or renewal date',
    ),
    DocumentType(
      kind: DocumentKind.warranty,
      label: 'Warranty',
      hint: 'Product warranty end date',
    ),
  ];

  static DocumentType of(DocumentKind kind) {
    return catalog.firstWhere((type) => type.kind == kind);
  }
}
