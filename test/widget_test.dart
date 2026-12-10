import 'package:flutter_test/flutter_test.dart';
import 'package:prime_store/app/app.dart';

void main() {
  testWidgets('PRIME app boots to the splash screen', (tester) async {
    await tester.pumpWidget(const PrimeApp());
    await tester.pump();
    expect(find.text('PRIME'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
  });
}
