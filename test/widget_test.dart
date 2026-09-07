import 'package:flutter_test/flutter_test.dart';
import 'package:expiry/main.dart';

void main() {
  testWidgets('shows document types', (tester) async {
    await tester.pumpWidget(const ExpiryApp());

    expect(find.text('Expiry'), findsOneWidget);
    expect(find.text('CNIC'), findsOneWidget);
    expect(find.text('Passport'), findsOneWidget);
    expect(find.text('Driving license'), findsOneWidget);
    expect(find.text('Warranty'), findsOneWidget);
  });
}
